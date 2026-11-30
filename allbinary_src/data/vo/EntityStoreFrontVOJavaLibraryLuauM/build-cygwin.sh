#!/usr/bin/env bash

# Checks the generated Luau sources with luau-analyze (type check in nonstrict mode + lint) and copies them to the output
# folder (META-INF/luau of the jar), keeping the Java package folders.
# The files are checked in a scratch tree with the runtime (J2SEForLuauLibraryLuauM: allbinary_java.luau and java/...) at its
# root, since every generated file requires the runtime root module allbinary_java by its relative path. Other modules are
# loaded at run time with JR.require("pkg.Class") (dynamic, not resolved by luau-analyze), so each file is checked on its own.
# luau-analyze always exits 0: a SyntaxError or TypeError line of a project file fails the build. Lint warnings are counted
# only. Each batch also checks a sentinel file whose known lint warning must be in the output, so a crash or an empty output
# can not pass.
# Every require("a.b.C") is also checked against this project's sources, the unpacked META-INF/luau of the Maven dependencies
# and the runtime folder, so a missing dependency fails the build instead of failing at runtime (the same check as Lua).
# Arguments: sourceDir outputDir analyzer failOnError [dependencyDir] [failOnMissingDependency] [runtimeDir]

set -uo pipefail

export PATH="/usr/local/bin:/usr/bin:/bin:$PATH"

source_dir="$(cygpath -u "$1")"
output_dir="$(cygpath -u "$2")"
analyzer="$3"
fail_on_error="$4"
dependency_dir=""
if [ "$#" -ge 5 ] && [ -n "$5" ]; then
    dependency_dir="$(cygpath -u "$5")"
fi
fail_on_missing_dependency="${6:-true}"
runtime_dir="$(cygpath -u "${7:-G:/mnt/bc/mydev/workluau/j2me/J2SEForLuauLibraryLuauM/src/main/java}")"

if [ ! -d "$source_dir" ]; then
    echo "No Luau sources: $source_dir"
    exit 0
fi

rm -rf "$output_dir"
mkdir -p "$output_dir"

mapfile -d '' sources < <(cd "$source_dir" && find . -type f -name '*.luau' -print0 | sort -z)
if [ "${#sources[@]}" -eq 0 ]; then
    echo "No Luau sources: $source_dir"
    exit 0
fi

if [ ! -f "$runtime_dir/allbinary_java.luau" ]; then
    echo "Luau runtime not found: $runtime_dir/allbinary_java.luau" >&2
    exit 1
fi

temp_root="$(cygpath -u "${TMPDIR:-/tmp}")"
check_dir="$(mktemp -d "$temp_root/luauchk.XXXXXX")"
trap 'rm -rf "$check_dir"' EXIT
cp -R "$runtime_dir/." "$check_dir/"
cp -R "$source_dir/." "$check_dir/"
sentinel="jcheck_sentinel.luau"
printf 'local jcheck_sentinel = 1\n' > "$check_dir/$sentinel"

analysis="$check_dir.analysis.txt"
: > "$analysis"
batches=0
batch=()
run_batch() {
    if [ "${#batch[@]}" -gt 0 ]; then
        ( cd "$check_dir" && "$analyzer" --formatter=plain "./$sentinel" "${batch[@]}" ) >> "$analysis" 2>&1
        batches=$((batches + 1))
        batch=()
    fi
}
# Batches keep the Windows command line under its 32K limit
for source in "${sources[@]}"; do
    batch+=("$source")
    if [ "${#batch[@]}" -ge 150 ]; then
        run_batch
    fi
done
run_batch

status=0
sentinels="$(grep -c "jcheck_sentinel.luau:.*jcheck_sentinel" "$analysis")"
if [ "$sentinels" -lt "$batches" ]; then
    echo "Luau analyzer output is missing ($sentinels of $batches batches): $analyzer" >&2
    head -20 "$analysis" >&2
    status=1
fi

# Errors of the project files (relative ./ paths). The runtime module required by a file is reported with its absolute path.
# "Code is too complex to typecheck" and "Type inference failed to complete" are limits of the type checker on very large
# functions (SWT anonymous classes), not errors in the code: they are counted and printed, not failures.
limits_pattern='TypeError: (Code is too complex to typecheck|Type inference failed to complete)'
limit_count="$(grep -E '^\./' "$analysis" | grep -v "^\./$sentinel:" | grep -cE "$limits_pattern")"
if [ "$limit_count" -gt 0 ]; then
    echo "Luau analyzer limits (not failures): $limit_count"
    grep -E '^\./' "$analysis" | grep -E "$limits_pattern" | head -20
fi
errors="$(grep -E '^\./[^:]+:[0-9]+:[0-9-]+: \(W[0-9]+\) (SyntaxError|TypeError)' "$analysis" | grep -v "^\./$sentinel:" | grep -vE "$limits_pattern")"
error_count=0
if [ -n "$errors" ]; then
    error_count="$(printf '%s\n' "$errors" | wc -l)"
fi
lint_count="$(grep -E '^\./' "$analysis" | grep -v "^\./$sentinel:" | grep -cvE '\) (SyntaxError|TypeError):')"
echo "Luau modules analyzed: ${#sources[@]} errors: $error_count lint warnings: $lint_count"
rm -f "$analysis"

if [ "$error_count" -gt 0 ]; then
    echo "Luau analysis errors: $error_count" >&2
    printf '%s\n' "$errors" | head -200 >&2
    if [ "$fail_on_error" = "true" ]; then
        status=1
    fi
fi

for source in "${sources[@]}"; do
    relative_path="${source#./}"
    mkdir -p "$output_dir/$(dirname "$relative_path")"
    cp "$source_dir/$relative_path" "$output_dir/$relative_path"
done
copied="$(find "$output_dir" -type f -name '*.luau' | wc -l)"
if [ "$copied" -ne "${#sources[@]}" ]; then
    echo "Luau output has $copied of ${#sources[@]} modules: $output_dir" >&2
    status=1
fi

declare -A module_found=()
missing=()
checked=0
require_pattern='require\("([^"]+)"\)'
while IFS= read -r line; do
    source="${line%%:*}"
    # Luau comments start with -- so a commented out require such as the Java library imports is not a dependency
    code="${line#*:}"
    code="${code%%--*}"
    while [[ $code =~ $require_pattern ]]; do
        module="${BASH_REMATCH[1]}"
        code="${code#*"${BASH_REMATCH[0]}"}"
        if [ -z "${module_found[$module]+set}" ]; then
            module_path="${module//.//}.luau"
            if [ -f "$source_dir/$module_path" ] || { [ -n "$dependency_dir" ] && [ -f "$dependency_dir/$module_path" ]; } || [ -f "$runtime_dir/$module_path" ]; then
                module_found[$module]=1
            else
                module_found[$module]=0
            fi
            checked=$((checked + 1))
        fi
        if [ "${module_found[$module]}" = "0" ]; then
            missing+=("${source#"$source_dir"/} requires $module")
        fi
    done
done < <(find "$source_dir" -type f -name '*.luau' -print0 | sort -z | xargs -0 -r grep -HE 'require\("[^"]+"\)')

echo "Luau required modules checked: $checked"
if [ "${#missing[@]}" -gt 0 ]; then
    echo "Luau missing dependencies: ${#missing[@]} (not in $source_dir or ${dependency_dir:-<no dependency directory>})" >&2
    printf '  %s\n' "${missing[@]}" >&2
    if [ "$fail_on_missing_dependency" = "true" ]; then
        status=1
    fi
fi

exit $status

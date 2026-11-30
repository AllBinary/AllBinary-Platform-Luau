--!nonstrict
local JR = require(("../../../../allbinary_java"))
local require, math, io, collectgarbage, string = JR.require, JR.math, JR.io, JR.collectgarbage, JR.string
-- Generated Code Do Not Modify
-- package javax.microedition.khronos.egl

local EGLConfig = {}
JR.loaded["javax.microedition.khronos.egl.EGLConfig"] = EGLConfig

require("java.lang.String")
local java_lazy, java_real = JR.java_lazy, JR.java_real

local RuntimeException = JR.java_lazy("java.lang.RuntimeException")

-- Java library Throwable. tostring gives the message like Java getMessage.
local function java_exception(className, message, cause)
    if cause == nil and type(message) == "table" then
        cause = message
        message = tostring(message)
    end
    local exception = {className = className, message = message, cause = cause}
    function exception:getMessage() return self.message end
    function exception:getCause() return self.cause end
    function exception:printStackTrace() print(debug.traceback(tostring(self))) end
    return setmetatable(exception, {__tostring = function(self) if self.message ~= nil then return tostring(self.message) end return self.className end})
end

local function java_idiv(a, b)
    local q = a / b
    if q < 0 then return math.ceil(q) end
    return math.floor(q)
end

local function java_int(value)
    -- a char (1 character string) whose type the converter did not know: (byte) name.charAt(i)
    if type(value) == "string" then
        local ok, code = pcall(utf8.codepoint, value)
        if ok and code ~= nil then return code end
        return string.byte(value) or 0
    end
    if value < 0 then return math.tointeger(math.ceil(value)) end
    return math.tointeger(math.floor(value))
end

-- class table EGLConfig is declared before the requires
EGLConfig.__index = EGLConfig
EGLConfig.className = "EGLConfig"
EGLConfig.javaClassName = "javax.microedition.khronos.egl.EGLConfig"


function EGLConfig._jinit(self)
        error(require("java.lang.RuntimeException").new(), 0)
    return self
end

function EGLConfig.new(...)
    local self = setmetatable({}, EGLConfig)
    EGLConfig._jinit(self, ...)
    return self
end

return EGLConfig


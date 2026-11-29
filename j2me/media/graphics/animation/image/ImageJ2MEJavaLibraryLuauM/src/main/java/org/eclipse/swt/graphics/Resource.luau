--!nonstrict
local JR = require(("../../../../allbinary_java"))
local require, math, io, collectgarbage, string = JR.require, JR.math, JR.io, JR.collectgarbage, JR.string
-- Generated Code Do Not Modify
-- package org.eclipse.swt.graphics

local Resource = {}
JR.loaded["org.eclipse.swt.graphics.Resource"] = Resource

require("java.lang.String")
local java_lazy, java_real = JR.java_lazy, JR.java_real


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

-- class table Resource is declared before the requires
Resource.__index = Resource
Resource.className = "Resource"
Resource.javaClassName = "org.eclipse.swt.graphics.Resource"

function Resource._jinit(self)
    return self
end

function Resource.new()
    return Resource._jinit(setmetatable({}, Resource))
end


function Resource:dispose()
end


function Resource:isDisposed()
        return false
end

return Resource


--!nonstrict
local JR = require(("../../../allbinary_java"))
local require, math, io, collectgarbage, string = JR.require, JR.math, JR.io, JR.collectgarbage, JR.string
--
-- AllBinary Open License Version 1
-- Copyright (c) 2011 AllBinary
-- 
-- By agreeing to this license you and any business entity you represent are
-- legally bound to the AllBinary Open License Version 1 legal agreement.
-- 
-- You may obtain the AllBinary Open License Version 1 legal agreement from
-- AllBinary or the root directory of AllBinary's AllBinary Platform repository.
-- 
-- Created By: Travis Berthelot
--  
-- Generated Code Do Not Modify
-- package org.allbinary.system

local Memory = {}
JR.loaded["org.allbinary.system.Memory"] = Memory

require("java.lang.String")
local java_lazy, java_real = JR.java_lazy, JR.java_real

local String = JR.java_lazy("java.lang.String")
local Runtime = JR.java_lazy("java.lang.Runtime")
local StringMaker = java_lazy("org.allbinary.logic.string.StringMaker")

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

--ActualPlatform
-- class table Memory is declared before the requires
Memory.__index = Memory
Memory.className = "Memory"
Memory.javaClassName = "org.allbinary.system.Memory"

function Memory._jinit(self)
    return self
end

function Memory.new()
    return Memory._jinit(setmetatable({}, Memory))
end


function Memory.getInfo()
        local stringBuffer = StringMaker.new()
        stringBuffer:append("Memory: Free: ")
        stringBuffer:appendlong(java_int(require("java.lang.Runtime").getRuntime():freeMemory()))
        stringBuffer:append(" Max: ")
        stringBuffer:appendlong(java_int(require("java.lang.Runtime").getRuntime():maxMemory()))
        stringBuffer:append(" Total: ")
        stringBuffer:appendlong(java_int(require("java.lang.Runtime").getRuntime():totalMemory()))
        return tostring(stringBuffer)
end

return Memory


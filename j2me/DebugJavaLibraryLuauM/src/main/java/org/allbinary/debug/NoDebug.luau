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
-- package org.allbinary.debug

local NoDebug = {}
JR.loaded["org.allbinary.debug.NoDebug"] = NoDebug

require("java.lang.String")
local java_lazy, java_real = JR.java_lazy, JR.java_real

local DebugInterface = require("org.allbinary.debug.DebugInterface")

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

-- class table NoDebug is declared before the requires
NoDebug.__index = NoDebug
NoDebug.className = "NoDebug"
NoDebug.javaClassName = "org.allbinary.debug.NoDebug"
NoDebug.java_implements = " DebugInterface "
NoDebug.java_interfaces = function() return {DebugInterface} end

function NoDebug._jinit(self)
    return self
end

function NoDebug.new()
    return NoDebug._jinit(setmetatable({}, NoDebug))
end


function NoDebug.getInstance()
        return NoDebug.SINGLETON
end


function NoDebug:start()
end


function NoDebug:stop()
end


function NoDebug:getMaxTime()
        return 10000
end


function NoDebug:getStartTime()
        return 0
end


function NoDebug:isRunning()
        return false
end

NoDebug.SINGLETON = NoDebug.new()

return NoDebug


--!nonstrict
local JR = require(("../../../allbinary_java"))
local require, math, io, collectgarbage, string = JR.require, JR.math, JR.io, JR.collectgarbage, JR.string
-- 
-- AllBinary Open License Version 1 
-- Copyright (c) 2022 AllBinary 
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
-- package org.allbinary.thread

local PriorityRunnable = {}
JR.loaded["org.allbinary.thread.PriorityRunnable"] = PriorityRunnable

require("java.lang.String")
local java_lazy, java_real = JR.java_lazy, JR.java_real

local Runnable = JR.java_lazy("java.lang.Runnable")
local Runnable = require("java.lang.Runnable")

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

-- Java interface
-- class table PriorityRunnable is declared before the requires
PriorityRunnable.__index = PriorityRunnable
PriorityRunnable.className = "PriorityRunnable"
PriorityRunnable.javaClassName = "org.allbinary.thread.PriorityRunnable"
setmetatable(PriorityRunnable, {__index = Runnable})
PriorityRunnable.java_interfaces = function() return {Runnable} end


function PriorityRunnable:getPriority()
    error("abstract method getPriority")
end


function PriorityRunnable:isDone()
    error("abstract method isDone")
end


function PriorityRunnable:reset()
    error("abstract method reset")
end

return PriorityRunnable


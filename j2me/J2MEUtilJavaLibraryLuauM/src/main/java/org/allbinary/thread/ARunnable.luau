--!nonstrict
local JR = require(("../../../allbinary_java"))
local require, math, io, collectgarbage, string = JR.require, JR.math, JR.io, JR.collectgarbage, JR.string
-- 
-- AllBinary Open License Version 1 
-- Copyright (c) 2025 AllBinary 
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

local ARunnable = {}
JR.loaded["org.allbinary.thread.ARunnable"] = ARunnable

require("java.lang.String")
local java_lazy, java_real = JR.java_lazy, JR.java_real

local Runnable = JR.java_lazy("java.lang.Runnable")
local JsType = java_lazy("jsinterop.annotations.JsType")
local JsMethod = java_lazy("jsinterop.annotations.JsMethod")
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

-- class table ARunnable is declared before the requires
ARunnable.__index = ARunnable
ARunnable.className = "ARunnable"
ARunnable.javaClassName = "org.allbinary.thread.ARunnable"
ARunnable.java_implements = " Runnable "
ARunnable.java_interfaces = function() return {Runnable} end

function ARunnable._jinit(self)
    return self
end

function ARunnable.new()
    return ARunnable._jinit(setmetatable({}, ARunnable))
end


function ARunnable:run()
end

return ARunnable


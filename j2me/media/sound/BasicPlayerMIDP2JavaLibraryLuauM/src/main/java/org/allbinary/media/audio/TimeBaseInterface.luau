--!nonstrict
local JR = require(("../../../../allbinary_java"))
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
-- package org.allbinary.media.audio

local TimeBaseInterface = {}
JR.loaded["org.allbinary.media.audio.TimeBaseInterface"] = TimeBaseInterface

require("java.lang.String")
local java_lazy, java_real = JR.java_lazy, JR.java_real

local MediaException = java_lazy("javax.microedition.media.MediaException")
local TimeBase = java_lazy("javax.microedition.media.TimeBase")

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
-- class table TimeBaseInterface is declared before the requires
TimeBaseInterface.__index = TimeBaseInterface
TimeBaseInterface.className = "TimeBaseInterface"
TimeBaseInterface.javaClassName = "org.allbinary.media.audio.TimeBaseInterface"


function TimeBaseInterface:getTimeBase()
    error("abstract method getTimeBase")
end


-- throws MediaException
function TimeBaseInterface:setTimeBase(timeBase)
    error("abstract method setTimeBase")
end

return TimeBaseInterface


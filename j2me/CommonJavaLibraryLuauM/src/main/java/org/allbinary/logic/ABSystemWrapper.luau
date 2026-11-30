--!nonstrict
local JR = require(("../../../allbinary_java"))
local require, math, io, collectgarbage, string = JR.require, JR.math, JR.io, JR.collectgarbage, JR.string
-- 
-- AllBinary Open License Version 1 
-- Copyright (c) 2026 AllBinary 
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
-- package org.allbinary.logic

local ABSystemWrapper = {}
JR.loaded["org.allbinary.logic.ABSystemWrapper"] = ABSystemWrapper

require("java.lang.String")
local java_lazy, java_real = JR.java_lazy, JR.java_real

local System = JR.java_lazy("java.lang.System")
local JsType = java_lazy("jsinterop.annotations.JsType")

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

-- class table ABSystemWrapper is declared before the requires
ABSystemWrapper.__index = ABSystemWrapper
ABSystemWrapper.className = "ABSystemWrapper"
ABSystemWrapper.javaClassName = "org.allbinary.logic.ABSystemWrapper"

function ABSystemWrapper._jinit(self)
    return self
end

function ABSystemWrapper.new()
    return ABSystemWrapper._jinit(setmetatable({}, ABSystemWrapper))
end


function ABSystemWrapper.getInstance()
        return ABSystemWrapper.instance_f
end


function ABSystemWrapper:arraycopy(src, srcPos, dest, destPos, length)
        table.move(src, (srcPos) + 1, (srcPos) + (length), (destPos) + 1, dest)
end


function ABSystemWrapper:currentTimeMillis()
        return require("java.lang.System").currentTimeMillis()
end

ABSystemWrapper.instance_f = ABSystemWrapper.new()

return ABSystemWrapper


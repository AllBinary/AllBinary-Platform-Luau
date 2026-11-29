--!nonstrict
local JR = require(("../../../../../allbinary_java"))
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
-- package org.allbinary.input.motion.button

local TouchButtonsPaintableFactory = {}
JR.loaded["org.allbinary.input.motion.button.TouchButtonsPaintableFactory"] = TouchButtonsPaintableFactory

require("java.lang.String")
local java_lazy, java_real = JR.java_lazy, JR.java_real

local BasicColor = java_lazy("org.allbinary.graphics.color.BasicColor")
local Paintable = java_lazy("org.allbinary.graphics.paint.Paintable")
local TouchButtonsPaintable = java_lazy("org.allbinary.input.motion.button.TouchButtonsPaintable")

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

-- class table TouchButtonsPaintableFactory is declared before the requires
TouchButtonsPaintableFactory.__index = TouchButtonsPaintableFactory
TouchButtonsPaintableFactory.className = "TouchButtonsPaintableFactory"
TouchButtonsPaintableFactory.javaClassName = "org.allbinary.input.motion.button.TouchButtonsPaintableFactory"

function TouchButtonsPaintableFactory._jinit(self)
    return self
end

function TouchButtonsPaintableFactory.new()
    return TouchButtonsPaintableFactory._jinit(setmetatable({}, TouchButtonsPaintableFactory))
end


function TouchButtonsPaintableFactory.getInstance(basicColor)
        return TouchButtonsPaintable.new(basicColor)
end

return TouchButtonsPaintableFactory


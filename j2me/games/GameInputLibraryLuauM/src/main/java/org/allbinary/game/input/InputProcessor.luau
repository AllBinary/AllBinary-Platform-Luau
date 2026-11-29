--!nonstrict
local JR = require(("../../../../allbinary_java"))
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
-- package org.allbinary.game.input

local InputProcessor = {}
JR.loaded["org.allbinary.game.input.InputProcessor"] = InputProcessor

require("java.lang.String")
local java_lazy, java_real = JR.java_lazy, JR.java_real

local Canvas = java_lazy("javax.microedition.lcdui.Canvas")
local GameInputStrings = java_lazy("org.allbinary.game.input.GameInputStrings")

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

-- class table InputProcessor is declared before the requires
InputProcessor.__index = InputProcessor
InputProcessor.className = "InputProcessor"
InputProcessor.javaClassName = "org.allbinary.game.input.InputProcessor"

function InputProcessor:_init_fields()
    self.gameInputStrings = GameInputStrings.getInstance()
end

function InputProcessor._jinit(self)
    InputProcessor._init_fields(self)
    return self
end

function InputProcessor.new()
    return InputProcessor._jinit(setmetatable({}, InputProcessor))
end


function InputProcessor:keyPressedByDevice(keyCode, deviceId)
end


function InputProcessor:keyReleasedByDevice(canvas, keyCode, deviceId)
end

return InputProcessor


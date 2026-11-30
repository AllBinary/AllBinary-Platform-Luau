--!nonstrict
local JR = require(("../../../../../allbinary_java"))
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
-- package org.allbinary.graphics.displayable.screen

local FullScreenPaintableFactory = {}
JR.loaded["org.allbinary.graphics.displayable.screen.FullScreenPaintableFactory"] = FullScreenPaintableFactory

require("java.lang.String")
local java_lazy, java_real = JR.java_lazy, JR.java_real

local FullScreenPaintable = java_lazy("org.allbinary.game.paint.FullScreenPaintable")
local Paintable = java_lazy("org.allbinary.graphics.paint.Paintable")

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

-- class table FullScreenPaintableFactory is declared before the requires
FullScreenPaintableFactory.__index = FullScreenPaintableFactory
FullScreenPaintableFactory.className = "FullScreenPaintableFactory"
FullScreenPaintableFactory.javaClassName = "org.allbinary.graphics.displayable.screen.FullScreenPaintableFactory"

function FullScreenPaintableFactory:_init_fields()
    self.paintable = FullScreenPaintable.getInstance()
end

function FullScreenPaintableFactory._jinit(self)
    FullScreenPaintableFactory._init_fields(self)
    return self
end

function FullScreenPaintableFactory.new()
    return FullScreenPaintableFactory._jinit(setmetatable({}, FullScreenPaintableFactory))
end


function FullScreenPaintableFactory.getInstance()
        return FullScreenPaintableFactory.instance_f
end

FullScreenPaintableFactory.instance_f = FullScreenPaintableFactory.new()

return FullScreenPaintableFactory


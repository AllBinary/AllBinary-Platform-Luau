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
-- package org.allbinary.graphics.paint

local Paintable = {}
JR.loaded["org.allbinary.graphics.paint.Paintable"] = Paintable

require("java.lang.String")
local java_lazy, java_real = JR.java_lazy, JR.java_real

local Graphics = java_lazy("javax.microedition.lcdui.Graphics")
local BasicColor = java_lazy("org.allbinary.graphics.color.BasicColor")
local PaintableInterface = require("org.allbinary.graphics.paint.PaintableInterface")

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

-- class table Paintable is declared before the requires
Paintable.__index = Paintable
Paintable.className = "Paintable"
Paintable.javaClassName = "org.allbinary.graphics.paint.Paintable"
Paintable.java_implements = " PaintableInterface "
Paintable.java_interfaces = function() return {PaintableInterface} end

function Paintable._jinit(self)
    return self
end

function Paintable.new()
    return Paintable._jinit(setmetatable({}, Paintable))
end


function Paintable:setBasicColorP(basicColor)
end


function Paintable:paint(graphics)
end


function Paintable:paintThreed(graphics)
end

return Paintable


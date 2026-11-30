--!nonstrict
local JR = require(("../../../../../../allbinary_java"))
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
-- package org.allbinary.media.graphics.geography.map

local ColorFromEventUtil = {}
JR.loaded["org.allbinary.media.graphics.geography.map.ColorFromEventUtil"] = ColorFromEventUtil

require("java.lang.String")
local java_lazy, java_real = JR.java_lazy, JR.java_real

local AllBinaryGameCanvas = java_lazy("org.allbinary.game.displayable.canvas.AllBinaryGameCanvas")
local BasicColor = java_lazy("org.allbinary.graphics.color.BasicColor")
local BasicColorFactory = java_lazy("org.allbinary.graphics.color.BasicColorFactory")
local BasicGeographicMap = java_lazy("org.allbinary.media.graphics.geography.map.BasicGeographicMap")
local GeographicMapCompositeInterface = java_lazy("org.allbinary.media.graphics.geography.map.GeographicMapCompositeInterface")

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

-- class table ColorFromEventUtil is declared before the requires
ColorFromEventUtil.__index = ColorFromEventUtil
ColorFromEventUtil.className = "ColorFromEventUtil"
ColorFromEventUtil.javaClassName = "org.allbinary.media.graphics.geography.map.ColorFromEventUtil"

function ColorFromEventUtil:_init_fields()
    self.YELLOW = BasicColorFactory.getInstance().YELLOW
    self.COLOR_INT = require("allbinary_java").number_value(self.YELLOW, "intValue")
end

function ColorFromEventUtil._jinit(self)
    ColorFromEventUtil._init_fields(self)
    return self
end

function ColorFromEventUtil.new()
    return ColorFromEventUtil._jinit(setmetatable({}, ColorFromEventUtil))
end


function ColorFromEventUtil.getInstance()
        return ColorFromEventUtil.instance_f
end


function ColorFromEventUtil:getForegroundColor(gameCanvasInterface)
        local color = self.YELLOW
        local geographicMapCompositeInterface = gameCanvasInterface:getLayerManager()
        local geographicMapInterface = geographicMapCompositeInterface:getGeographicMapInterface()[1]
        if geographicMapInterface ~= nil then
            local foregroundBasicColor = geographicMapInterface:getForegroundBasicColor()
            color = foregroundBasicColor
        end
        return color
end

ColorFromEventUtil.instance_f = ColorFromEventUtil.new()

return ColorFromEventUtil


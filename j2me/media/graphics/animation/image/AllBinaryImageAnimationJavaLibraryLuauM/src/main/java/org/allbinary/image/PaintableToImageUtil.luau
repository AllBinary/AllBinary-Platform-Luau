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
-- package org.allbinary.image

local PaintableToImageUtil = {}
JR.loaded["org.allbinary.image.PaintableToImageUtil"] = PaintableToImageUtil

require("java.lang.String")
local java_lazy, java_real = JR.java_lazy, JR.java_real

local Exception = JR.java_lazy("java.lang.Exception")
local Graphics = java_lazy("javax.microedition.lcdui.Graphics")
local Image = java_lazy("javax.microedition.lcdui.Image")
local PaintableInterface = java_lazy("org.allbinary.graphics.paint.PaintableInterface")
local GameFeatureImageCacheFactory = java_lazy("org.allbinary.image.GameFeatureImageCacheFactory")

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

-- class table PaintableToImageUtil is declared before the requires
PaintableToImageUtil.__index = PaintableToImageUtil
PaintableToImageUtil.className = "PaintableToImageUtil"
PaintableToImageUtil.javaClassName = "org.allbinary.image.PaintableToImageUtil"

function PaintableToImageUtil._jinit(self)
    return self
end

function PaintableToImageUtil.new()
    return PaintableToImageUtil._jinit(setmetatable({}, PaintableToImageUtil))
end


-- throws Exception
function PaintableToImageUtil.getImage(paintableInterface, width, height)
        local image = GameFeatureImageCacheFactory.getInstance():get((getmetatable(PaintableToImageUtil.instance_f).javaClassName or getmetatable(PaintableToImageUtil.instance_f).className), width, height)
        local graphics = image:getGraphics()
        paintableInterface:paint(graphics)
        return image
end

PaintableToImageUtil.instance_f = PaintableToImageUtil.new()

return PaintableToImageUtil


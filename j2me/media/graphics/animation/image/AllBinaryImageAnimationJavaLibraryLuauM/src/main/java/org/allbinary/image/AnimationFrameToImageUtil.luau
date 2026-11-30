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

local AnimationFrameToImageUtil = {}
JR.loaded["org.allbinary.image.AnimationFrameToImageUtil"] = AnimationFrameToImageUtil

require("java.lang.String")
local java_lazy, java_real = JR.java_lazy, JR.java_real

local Exception = JR.java_lazy("java.lang.Exception")
local Graphics = java_lazy("javax.microedition.lcdui.Graphics")
local Image = java_lazy("javax.microedition.lcdui.Image")
local Animation = java_lazy("org.allbinary.animation.Animation")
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

-- class table AnimationFrameToImageUtil is declared before the requires
AnimationFrameToImageUtil.__index = AnimationFrameToImageUtil
AnimationFrameToImageUtil.className = "AnimationFrameToImageUtil"
AnimationFrameToImageUtil.javaClassName = "org.allbinary.image.AnimationFrameToImageUtil"

function AnimationFrameToImageUtil._jinit(self)
    return self
end

function AnimationFrameToImageUtil.new()
    return AnimationFrameToImageUtil._jinit(setmetatable({}, AnimationFrameToImageUtil))
end


function AnimationFrameToImageUtil.getInstance()
        return AnimationFrameToImageUtil.instance_f
end


-- throws Exception
function AnimationFrameToImageUtil:getInstanceTranslate(width, height, animationInterface)
        local image = GameFeatureImageCacheFactory.getInstance():get((getmetatable(AnimationFrameToImageUtil.instance_f).javaClassName or getmetatable(AnimationFrameToImageUtil.instance_f).className), (JR.arshift((width * 3), 1)), (JR.arshift((height * 3), 1)))
        local graphics = image:getGraphics()
        local tranlateX = (JR.arshift(width, 2))
        local tranlateY = (JR.arshift(height, 2))
        graphics:translate(tranlateX, tranlateY)
        animationInterface:paintXY(graphics, 0, 0)
        graphics:translate(-tranlateX, -tranlateY)
        return image
end


-- throws Exception
function AnimationFrameToImageUtil:getInstanceWH(width, height, animationInterface)
        local image = GameFeatureImageCacheFactory.getInstance():get((getmetatable(AnimationFrameToImageUtil.instance_f).javaClassName or getmetatable(AnimationFrameToImageUtil.instance_f).className), width, height)
        local graphics = image:getGraphics()
        animationInterface:paintXY(graphics, 0, 0)
        return image
end

AnimationFrameToImageUtil.instance_f = AnimationFrameToImageUtil.new()

return AnimationFrameToImageUtil


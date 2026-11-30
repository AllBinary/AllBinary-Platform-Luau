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
-- package org.allbinary.animation

local NullSpecialAnimationFactory = {}
JR.loaded["org.allbinary.animation.NullSpecialAnimationFactory"] = NullSpecialAnimationFactory

require("java.lang.String")
local java_lazy, java_real = JR.java_lazy, JR.java_real

local Exception = JR.java_lazy("java.lang.Exception")
local SpecialAnimation = java_lazy("org.allbinary.animation.special.SpecialAnimation")
local ScaleProperties = java_lazy("org.allbinary.media.ScaleProperties")
local AnimationInterfaceFactoryInterface = require("org.allbinary.animation.AnimationInterfaceFactoryInterface")
local ProceduralAnimationInterfaceFactoryInterface = require("org.allbinary.animation.ProceduralAnimationInterfaceFactoryInterface")
local Animation = java_lazy("org.allbinary.animation.Animation")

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

-- class table NullSpecialAnimationFactory is declared before the requires
NullSpecialAnimationFactory.__index = NullSpecialAnimationFactory
NullSpecialAnimationFactory.className = "NullSpecialAnimationFactory"
NullSpecialAnimationFactory.javaClassName = "org.allbinary.animation.NullSpecialAnimationFactory"
NullSpecialAnimationFactory.java_implements = " AnimationInterfaceFactoryInterface ProceduralAnimationInterfaceFactoryInterface "
NullSpecialAnimationFactory.java_interfaces = function() return {AnimationInterfaceFactoryInterface, ProceduralAnimationInterfaceFactoryInterface} end


function NullSpecialAnimationFactory._jinit(self)
    return self
end

function NullSpecialAnimationFactory.new(...)
    local self = setmetatable({}, NullSpecialAnimationFactory)
    NullSpecialAnimationFactory._jinit(self, ...)
    return self
end


function NullSpecialAnimationFactory.getFactoryInstance()
        return NullSpecialAnimationFactory.NULL_SPECIAL_ANIMATION_FACTORY
end


-- throws Exception
function NullSpecialAnimationFactory:getInstance(instanceId)
        return SpecialAnimation.getInstance()
end


-- throws Exception
function NullSpecialAnimationFactory:getInstanceAnimation(animationInterface)
        return SpecialAnimation.getInstance()
end


function NullSpecialAnimationFactory:setInitialScale(scaleProperties)
end

NullSpecialAnimationFactory.NULL_SPECIAL_ANIMATION_FACTORY = NullSpecialAnimationFactory.new()

return NullSpecialAnimationFactory


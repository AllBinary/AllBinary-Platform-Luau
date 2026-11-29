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
-- package org.allbinary.animation.transition.shake

local ShakeAnimationListener = {}
JR.loaded["org.allbinary.animation.transition.shake.ShakeAnimationListener"] = ShakeAnimationListener

require("java.lang.String")
local java_lazy, java_real = JR.java_lazy, JR.java_real

local ShakeEvent = java_lazy("org.allbinary.animation.transition.shake.ShakeEvent")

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

-- class table ShakeAnimationListener is declared before the requires
ShakeAnimationListener.__index = ShakeAnimationListener
ShakeAnimationListener.className = "ShakeAnimationListener"
ShakeAnimationListener.javaClassName = "org.allbinary.animation.transition.shake.ShakeAnimationListener"

function ShakeAnimationListener._jinit(self)
    return self
end

function ShakeAnimationListener.new()
    return ShakeAnimationListener._jinit(setmetatable({}, ShakeAnimationListener))
end


function ShakeAnimationListener:onSmallShakeEvent()
end


function ShakeAnimationListener:onMediumShakeEvent()
end


function ShakeAnimationListener:onLargeShakeEvent()
end


function ShakeAnimationListener:onShakeEvent(shakeEvent)
end


function ShakeAnimationListener:getType()
        return 0
end

return ShakeAnimationListener


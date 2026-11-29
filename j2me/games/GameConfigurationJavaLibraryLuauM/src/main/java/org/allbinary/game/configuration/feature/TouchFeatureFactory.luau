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
-- package org.allbinary.game.configuration.feature

local TouchFeatureFactory = {}
JR.loaded["org.allbinary.game.configuration.feature.TouchFeatureFactory"] = TouchFeatureFactory

require("java.lang.String")
local java_lazy, java_real = JR.java_lazy, JR.java_real

local TouchFeature = java_lazy("org.allbinary.game.configuration.feature.TouchFeature")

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

-- class table TouchFeatureFactory is declared before the requires
TouchFeatureFactory.__index = TouchFeatureFactory
TouchFeatureFactory.className = "TouchFeatureFactory"
TouchFeatureFactory.javaClassName = "org.allbinary.game.configuration.feature.TouchFeatureFactory"

function TouchFeatureFactory:_init_fields()
    self.TOUCH_ENABLED = TouchFeature.new("Touch Enabled")
    self.SHOW_SCREEN_BUTTONS = TouchFeature.new("Show")
    self.AUTO_HIDE_SHOW_SCREEN_BUTTONS = TouchFeature.new("Auto Hide (One Level)")
    self.HIDE_SCREEN_BUTTONS = TouchFeature.new("Hide")
end


function TouchFeatureFactory.getInstance()
        return TouchFeatureFactory.instance_f
end


function TouchFeatureFactory._jinit(self)
    TouchFeatureFactory._init_fields(self)
    return self
end

function TouchFeatureFactory.new(...)
    local self = setmetatable({}, TouchFeatureFactory)
    TouchFeatureFactory._jinit(self, ...)
    return self
end

TouchFeatureFactory.instance_f = TouchFeatureFactory.new()

return TouchFeatureFactory


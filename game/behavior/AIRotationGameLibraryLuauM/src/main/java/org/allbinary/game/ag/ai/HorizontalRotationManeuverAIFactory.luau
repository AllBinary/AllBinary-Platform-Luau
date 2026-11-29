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
-- package org.allbinary.game.ag.ai

local HorizontalRotationManeuverAIFactory = {}
JR.loaded["org.allbinary.game.ag.ai.HorizontalRotationManeuverAIFactory"] = HorizontalRotationManeuverAIFactory

require("java.lang.String")
local java_lazy, java_real = JR.java_lazy, JR.java_real

local ArtificialIntelligenceInterface = java_lazy("org.allbinary.ai.ArtificialIntelligenceInterface")
local ArtificialIntelligenceInterfaceFactoryInterface = java_lazy("org.allbinary.game.ai.ArtificialIntelligenceInterfaceFactoryInterface")
local GameInput = java_lazy("org.allbinary.game.input.GameInput")
local AllBinaryLayer = java_lazy("org.allbinary.layer.AllBinaryLayer")
local ABHashtable = java_lazy("org.allbinary.util.ABHashtable")
local HorizontaRotationManeuverAI = java_lazy("org.allbinary.game.ag.ai.HorizontaRotationManeuverAI")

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

-- class table HorizontalRotationManeuverAIFactory is declared before the requires
HorizontalRotationManeuverAIFactory.__index = HorizontalRotationManeuverAIFactory
HorizontalRotationManeuverAIFactory.className = "HorizontalRotationManeuverAIFactory"
HorizontalRotationManeuverAIFactory.javaClassName = "org.allbinary.game.ag.ai.HorizontalRotationManeuverAIFactory"
HorizontalRotationManeuverAIFactory.java_implements = " ArtificialIntelligenceInterfaceFactoryInterface "
HorizontalRotationManeuverAIFactory.java_interfaces = function() return {ArtificialIntelligenceInterfaceFactoryInterface} end

function HorizontalRotationManeuverAIFactory._jinit(self)
    return self
end

function HorizontalRotationManeuverAIFactory.new()
    return HorizontalRotationManeuverAIFactory._jinit(setmetatable({}, HorizontalRotationManeuverAIFactory))
end


function HorizontalRotationManeuverAIFactory:getInstance(hashtable, ownerLayerInterface, gameInput)
        return HorizontaRotationManeuverAI.new(ownerLayerInterface, gameInput)
end

return HorizontalRotationManeuverAIFactory


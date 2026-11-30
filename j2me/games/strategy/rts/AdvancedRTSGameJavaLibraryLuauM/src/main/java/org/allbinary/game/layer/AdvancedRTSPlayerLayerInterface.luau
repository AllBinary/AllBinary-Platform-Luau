--!nonstrict
local JR = require(("../../../../allbinary_java"))
local require, math, io, collectgarbage, string = JR.require, JR.math, JR.io, JR.collectgarbage, JR.string
-- 
-- AllBinary Open License Version 1 
-- Copyright (c) 2006 AllBinary 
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
-- package org.allbinary.game.layer

local AdvancedRTSPlayerLayerInterface = {}
JR.loaded["org.allbinary.game.layer.AdvancedRTSPlayerLayerInterface"] = AdvancedRTSPlayerLayerInterface

require("java.lang.String")
local java_lazy, java_real = JR.java_lazy, JR.java_real

local GameType = java_lazy("org.allbinary.game.GameType")
local BasicColor = java_lazy("org.allbinary.graphics.color.BasicColor")
local RTSPlayerLayerInterface = require("org.allbinary.game.layer.RTSPlayerLayerInterface")
local AdvancedPlayerOwnedRTSLayers = java_lazy("org.allbinary.game.layer.AdvancedPlayerOwnedRTSLayers")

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

-- Java interface
-- class table AdvancedRTSPlayerLayerInterface is declared before the requires
AdvancedRTSPlayerLayerInterface.__index = AdvancedRTSPlayerLayerInterface
AdvancedRTSPlayerLayerInterface.className = "AdvancedRTSPlayerLayerInterface"
AdvancedRTSPlayerLayerInterface.javaClassName = "org.allbinary.game.layer.AdvancedRTSPlayerLayerInterface"
setmetatable(AdvancedRTSPlayerLayerInterface, {__index = RTSPlayerLayerInterface})
AdvancedRTSPlayerLayerInterface.java_interfaces = function() return {RTSPlayerLayerInterface} end


function AdvancedRTSPlayerLayerInterface:getAdvancedPlayerOwnedRTSLayers()
    error("abstract method getAdvancedPlayerOwnedRTSLayers")
end


function AdvancedRTSPlayerLayerInterface:isLocalPlayer()
    error("abstract method isLocalPlayer")
end


function AdvancedRTSPlayerLayerInterface:getGameType()
    error("abstract method getGameType")
end


function AdvancedRTSPlayerLayerInterface:getDecalBasicColor()
    error("abstract method getDecalBasicColor")
end

return AdvancedRTSPlayerLayerInterface


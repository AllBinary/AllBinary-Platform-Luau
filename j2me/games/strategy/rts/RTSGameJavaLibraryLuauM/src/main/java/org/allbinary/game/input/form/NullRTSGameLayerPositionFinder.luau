--!nonstrict
local JR = require(("../../../../../allbinary_java"))
local require, math, io, collectgarbage, string = JR.require, JR.math, JR.io, JR.collectgarbage, JR.string
-- 
-- AllBinary Open License Version 1 
-- Copyright (c) 2003 AllBinary 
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
-- package org.allbinary.game.input.form

local NullRTSGameLayerPositionFinder = {}
JR.loaded["org.allbinary.game.input.form.NullRTSGameLayerPositionFinder"] = NullRTSGameLayerPositionFinder

require("java.lang.String")
local java_lazy, java_real = JR.java_lazy, JR.java_real

local LayerPositionFinderInterface = java_lazy("org.allbinary.game.input.LayerPositionFinderInterface")
local AllBinaryLayer = java_lazy("org.allbinary.layer.AllBinaryLayer")
local GeographicMapCellPosition = java_lazy("org.allbinary.media.graphics.geography.map.GeographicMapCellPosition")
local DropCellPositionHistory = java_lazy("org.allbinary.media.graphics.geography.map.drop.DropCellPositionHistory")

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

-- class table NullRTSGameLayerPositionFinder is declared before the requires
NullRTSGameLayerPositionFinder.__index = NullRTSGameLayerPositionFinder
NullRTSGameLayerPositionFinder.className = "NullRTSGameLayerPositionFinder"
NullRTSGameLayerPositionFinder.javaClassName = "org.allbinary.game.input.form.NullRTSGameLayerPositionFinder"
NullRTSGameLayerPositionFinder.java_implements = " LayerPositionFinderInterface "
NullRTSGameLayerPositionFinder.java_interfaces = function() return {LayerPositionFinderInterface} end


function NullRTSGameLayerPositionFinder.getInstance()
        return NullRTSGameLayerPositionFinder.instance_f
end


function NullRTSGameLayerPositionFinder._jinit(self)
    return self
end

function NullRTSGameLayerPositionFinder.new(...)
    local self = setmetatable({}, NullRTSGameLayerPositionFinder)
    NullRTSGameLayerPositionFinder._jinit(self, ...)
    return self
end


function NullRTSGameLayerPositionFinder:getLayerInterface(geographicMapCellPosition)
        local layerInterface = DropCellPositionHistory.getInstance():getLayerInterface(geographicMapCellPosition)
        return layerInterface
end

NullRTSGameLayerPositionFinder.instance_f = NullRTSGameLayerPositionFinder.new()

return NullRTSGameLayerPositionFinder


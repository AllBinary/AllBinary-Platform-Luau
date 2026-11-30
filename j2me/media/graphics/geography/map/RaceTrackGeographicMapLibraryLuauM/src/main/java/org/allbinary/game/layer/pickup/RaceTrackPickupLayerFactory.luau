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
-- package org.allbinary.game.layer.pickup

local RaceTrackPickupLayerFactory = {}
JR.loaded["org.allbinary.game.layer.pickup.RaceTrackPickupLayerFactory"] = RaceTrackPickupLayerFactory

require("java.lang.String")
local java_lazy, java_real = JR.java_lazy, JR.java_real

local Exception = JR.java_lazy("java.lang.Exception")
local AllBinaryLayer = java_lazy("org.allbinary.layer.AllBinaryLayer")
local AllBinaryLayerFactoryInterface = java_lazy("org.allbinary.layer.AllBinaryLayerFactoryInterface")
local RaceTrackPickupLayer = java_lazy("org.allbinary.game.layer.pickup.RaceTrackPickupLayer")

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

-- class table RaceTrackPickupLayerFactory is declared before the requires
RaceTrackPickupLayerFactory.__index = RaceTrackPickupLayerFactory
RaceTrackPickupLayerFactory.className = "RaceTrackPickupLayerFactory"
RaceTrackPickupLayerFactory.javaClassName = "org.allbinary.game.layer.pickup.RaceTrackPickupLayerFactory"
RaceTrackPickupLayerFactory.java_implements = " AllBinaryLayerFactoryInterface "
RaceTrackPickupLayerFactory.java_interfaces = function() return {AllBinaryLayerFactoryInterface} end

function RaceTrackPickupLayerFactory._jinit(self)
    return self
end

function RaceTrackPickupLayerFactory.new()
    return RaceTrackPickupLayerFactory._jinit(setmetatable({}, RaceTrackPickupLayerFactory))
end


-- throws Exception
function RaceTrackPickupLayerFactory:getInstance()
        return RaceTrackPickupLayer.new()
end

return RaceTrackPickupLayerFactory


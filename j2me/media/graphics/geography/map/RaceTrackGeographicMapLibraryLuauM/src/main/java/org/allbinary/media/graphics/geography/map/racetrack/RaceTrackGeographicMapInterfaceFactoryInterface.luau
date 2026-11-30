--!nonstrict
local JR = require(("../../../../../../../allbinary_java"))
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
-- package org.allbinary.media.graphics.geography.map.racetrack

local RaceTrackGeographicMapInterfaceFactoryInterface = {}
JR.loaded["org.allbinary.media.graphics.geography.map.racetrack.RaceTrackGeographicMapInterfaceFactoryInterface"] = RaceTrackGeographicMapInterfaceFactoryInterface

require("java.lang.String")
local java_lazy, java_real = JR.java_lazy, JR.java_real

local Integer = JR.java_lazy("java.lang.Integer")
local Exception = JR.java_lazy("java.lang.Exception")
local RaceTrackGeographicMap = java_lazy("org.allbinary.media.graphics.geography.map.racetrack.RaceTrackGeographicMap")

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
-- class table RaceTrackGeographicMapInterfaceFactoryInterface is declared before the requires
RaceTrackGeographicMapInterfaceFactoryInterface.__index = RaceTrackGeographicMapInterfaceFactoryInterface
RaceTrackGeographicMapInterfaceFactoryInterface.className = "RaceTrackGeographicMapInterfaceFactoryInterface"
RaceTrackGeographicMapInterfaceFactoryInterface.javaClassName = "org.allbinary.media.graphics.geography.map.racetrack.RaceTrackGeographicMapInterfaceFactoryInterface"


-- throws Exception
function RaceTrackGeographicMapInterfaceFactoryInterface:getLevelInstance(id)
    error("abstract method getLevelInstance")
end


-- throws Exception
function RaceTrackGeographicMapInterfaceFactoryInterface:getTrackInstance(id)
    error("abstract method getTrackInstance")
end

return RaceTrackGeographicMapInterfaceFactoryInterface


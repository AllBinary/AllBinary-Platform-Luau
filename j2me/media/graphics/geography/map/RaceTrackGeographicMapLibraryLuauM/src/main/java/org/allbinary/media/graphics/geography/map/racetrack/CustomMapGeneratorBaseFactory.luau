--!nonstrict
local JR = require(("../../../../../../../allbinary_java"))
local require, math, io, collectgarbage, string = JR.require, JR.math, JR.io, JR.collectgarbage, JR.string
-- 
-- AllBinary Open License Version 1 
-- Copyright (c) 2022 AllBinary 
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

local CustomMapGeneratorBaseFactory = {}
JR.loaded["org.allbinary.media.graphics.geography.map.racetrack.CustomMapGeneratorBaseFactory"] = CustomMapGeneratorBaseFactory

require("java.lang.String")
local java_lazy, java_real = JR.java_lazy, JR.java_real

local Exception = JR.java_lazy("java.lang.Exception")
local CustomMapGeneratorBase = java_lazy("org.allbinary.media.graphics.geography.map.racetrack.CustomMapGeneratorBase")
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

-- class table CustomMapGeneratorBaseFactory is declared before the requires
CustomMapGeneratorBaseFactory.__index = CustomMapGeneratorBaseFactory
CustomMapGeneratorBaseFactory.className = "CustomMapGeneratorBaseFactory"
CustomMapGeneratorBaseFactory.javaClassName = "org.allbinary.media.graphics.geography.map.racetrack.CustomMapGeneratorBaseFactory"


function CustomMapGeneratorBaseFactory.getInstance()
        return CustomMapGeneratorBaseFactory.instance_f
end


function CustomMapGeneratorBaseFactory._jinit(self)
    return self
end

function CustomMapGeneratorBaseFactory.new(...)
    local self = setmetatable({}, CustomMapGeneratorBaseFactory)
    CustomMapGeneratorBaseFactory._jinit(self, ...)
    return self
end


-- throws Exception
function CustomMapGeneratorBaseFactory:create(raceTrackGeographicMap)
        return CustomMapGeneratorBase.new()
end

CustomMapGeneratorBaseFactory.instance_f = CustomMapGeneratorBaseFactory.new()

return CustomMapGeneratorBaseFactory


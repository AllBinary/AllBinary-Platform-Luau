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
-- package org.allbinary.layer

local LayerProcessorInterface = {}
JR.loaded["org.allbinary.layer.LayerProcessorInterface"] = LayerProcessorInterface

require("java.lang.String")
local java_lazy, java_real = JR.java_lazy, JR.java_real

local Exception = JR.java_lazy("java.lang.Exception")
local BasicLayerProcessorInterface = require("org.allbinary.layer.BasicLayerProcessorInterface")
local AllBinaryLayer = java_lazy("org.allbinary.layer.AllBinaryLayer")
local AllBinaryLayerManager = java_lazy("org.allbinary.layer.AllBinaryLayerManager")
local LayerManager = java_lazy("org.allbinary.layer.LayerManager")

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
-- class table LayerProcessorInterface is declared before the requires
LayerProcessorInterface.__index = LayerProcessorInterface
LayerProcessorInterface.className = "LayerProcessorInterface"
LayerProcessorInterface.javaClassName = "org.allbinary.layer.LayerProcessorInterface"
setmetatable(LayerProcessorInterface, {__index = BasicLayerProcessorInterface})
LayerProcessorInterface.java_interfaces = function() return {BasicLayerProcessorInterface} end


function LayerProcessorInterface:getLayerManager()
    error("abstract method getLayerManager")
end


-- throws Exception
function LayerProcessorInterface:processAt(allBinaryLayerManager, layerInterface, index)
    error("abstract method processAt")
end


-- throws Exception
function LayerProcessorInterface:isProcessorLayer(layerInterface)
    error("abstract method isProcessorLayer")
end

return LayerProcessorInterface


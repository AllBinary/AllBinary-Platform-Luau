--!nonstrict
local JR = require(("../../../../allbinary_java"))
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
-- package org.allbinary.layer.event

local LayerManagerEventListener = {}
JR.loaded["org.allbinary.layer.event.LayerManagerEventListener"] = LayerManagerEventListener

require("java.lang.String")
local java_lazy, java_real = JR.java_lazy, JR.java_real

local Exception = JR.java_lazy("java.lang.Exception")
local AllBinaryEventObject = java_lazy("org.allbinary.logic.util.event.AllBinaryEventObject")
local LayerManagerEventListenerInterface = require("org.allbinary.layer.event.LayerManagerEventListenerInterface")
local LayerManagerEvent = java_lazy("org.allbinary.layer.event.LayerManagerEvent")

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

-- class table LayerManagerEventListener is declared before the requires
LayerManagerEventListener.__index = LayerManagerEventListener
LayerManagerEventListener.className = "LayerManagerEventListener"
LayerManagerEventListener.javaClassName = "org.allbinary.layer.event.LayerManagerEventListener"
LayerManagerEventListener.java_implements = " LayerManagerEventListenerInterface "
LayerManagerEventListener.java_interfaces = function() return {LayerManagerEventListenerInterface} end

function LayerManagerEventListener._jinit(self)
    return self
end

function LayerManagerEventListener.new()
    return LayerManagerEventListener._jinit(setmetatable({}, LayerManagerEventListener))
end


function LayerManagerEventListener:onEvent(eventObject)
end


-- throws Exception
function LayerManagerEventListener:onCreateLayerManagerEvent(layerManagerEvent)
end


-- throws Exception
function LayerManagerEventListener:onDeleteLayerManagerEvent(layerManagerEvent)
end

return LayerManagerEventListener


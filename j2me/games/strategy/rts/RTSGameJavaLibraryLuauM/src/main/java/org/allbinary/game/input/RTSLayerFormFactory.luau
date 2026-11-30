--!nonstrict
local JR = require(("../../../../allbinary_java"))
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
-- package org.allbinary.game.input

local RTSLayerFormFactory = {}
JR.loaded["org.allbinary.game.input.RTSLayerFormFactory"] = RTSLayerFormFactory

require("java.lang.String")
local java_lazy, java_real = JR.java_lazy, JR.java_real

local RuntimeException = JR.java_lazy("java.lang.RuntimeException")
local RTSLayer = java_lazy("org.allbinary.game.layer.RTSLayer")
local ScrollSelectionForm = java_lazy("org.allbinary.graphics.form.ScrollSelectionForm")
local RTSLayerFormFactoryInterface = require("org.allbinary.game.input.RTSLayerFormFactoryInterface")

-- Java library Throwable. tostring gives the message like Java getMessage.
local function java_exception(className, message, cause)
    if cause == nil and type(message) == "table" then
        cause = message
        message = tostring(message)
    end
    local exception = {className = className, message = message, cause = cause}
    function exception:getMessage() return self.message end
    function exception:getCause() return self.cause end
    function exception:printStackTrace() print(debug.traceback(tostring(self))) end
    return setmetatable(exception, {__tostring = function(self) if self.message ~= nil then return tostring(self.message) end return self.className end})
end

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

-- class table RTSLayerFormFactory is declared before the requires
RTSLayerFormFactory.__index = RTSLayerFormFactory
RTSLayerFormFactory.className = "RTSLayerFormFactory"
RTSLayerFormFactory.javaClassName = "org.allbinary.game.input.RTSLayerFormFactory"
RTSLayerFormFactory.java_implements = " RTSLayerFormFactoryInterface "
RTSLayerFormFactory.java_interfaces = function() return {RTSLayerFormFactoryInterface} end

function RTSLayerFormFactory._jinit(self)
    return self
end

function RTSLayerFormFactory.new()
    return RTSLayerFormFactory._jinit(setmetatable({}, RTSLayerFormFactory))
end


function RTSLayerFormFactory:getInstance(rtsLayer)
        error(require("java.lang.RuntimeException").new(), 0)
end

return RTSLayerFormFactory


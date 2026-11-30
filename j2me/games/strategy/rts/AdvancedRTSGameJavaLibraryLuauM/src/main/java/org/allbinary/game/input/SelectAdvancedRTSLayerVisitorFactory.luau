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
-- package org.allbinary.game.input

local SelectAdvancedRTSLayerVisitorFactory = {}
JR.loaded["org.allbinary.game.input.SelectAdvancedRTSLayerVisitorFactory"] = SelectAdvancedRTSLayerVisitorFactory

require("java.lang.String")
local java_lazy, java_real = JR.java_lazy, JR.java_real

local Visitor = java_lazy("org.allbinary.logic.util.visitor.Visitor")
local SelectRTSLayerVisitorFactoryInterface = require("org.allbinary.game.input.SelectRTSLayerVisitorFactoryInterface")
local SelectAdvancedRTSLayerVisitor = java_lazy("org.allbinary.game.input.SelectAdvancedRTSLayerVisitor")
local SelectedRTSLayersPlayerGameInput = java_lazy("org.allbinary.game.input.SelectedRTSLayersPlayerGameInput")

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

-- class table SelectAdvancedRTSLayerVisitorFactory is declared before the requires
SelectAdvancedRTSLayerVisitorFactory.__index = SelectAdvancedRTSLayerVisitorFactory
SelectAdvancedRTSLayerVisitorFactory.className = "SelectAdvancedRTSLayerVisitorFactory"
SelectAdvancedRTSLayerVisitorFactory.javaClassName = "org.allbinary.game.input.SelectAdvancedRTSLayerVisitorFactory"
SelectAdvancedRTSLayerVisitorFactory.java_implements = " SelectRTSLayerVisitorFactoryInterface "
SelectAdvancedRTSLayerVisitorFactory.java_interfaces = function() return {SelectRTSLayerVisitorFactoryInterface} end


function SelectAdvancedRTSLayerVisitorFactory.getInstance()
        return SelectAdvancedRTSLayerVisitorFactory.instance_f
end


function SelectAdvancedRTSLayerVisitorFactory._jinit(self)
    return self
end

function SelectAdvancedRTSLayerVisitorFactory.new(...)
    local self = setmetatable({}, SelectAdvancedRTSLayerVisitorFactory)
    SelectAdvancedRTSLayerVisitorFactory._jinit(self, ...)
    return self
end


function SelectAdvancedRTSLayerVisitorFactory:create(selectedRTSLayersPlayerGameInput)
        return SelectAdvancedRTSLayerVisitor.new(selectedRTSLayersPlayerGameInput)
end

SelectAdvancedRTSLayerVisitorFactory.instance_f = SelectAdvancedRTSLayerVisitorFactory.new()

return SelectAdvancedRTSLayerVisitorFactory


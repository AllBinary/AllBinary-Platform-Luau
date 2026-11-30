--!nonstrict
local JR = require(("../../../../allbinary_java"))
local require, math, io, collectgarbage, string = JR.require, JR.math, JR.io, JR.collectgarbage, JR.string
-- 
-- AllBinary Open License Version 1 
-- Copyright (c) 2025 AllBinary 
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

local NullPlayerGameInputComposite = {}
JR.loaded["org.allbinary.game.input.NullPlayerGameInputComposite"] = NullPlayerGameInputComposite

require("java.lang.String")
local java_lazy, java_real = JR.java_lazy, JR.java_real

local String = JR.java_lazy("java.lang.String")
local Exception = JR.java_lazy("java.lang.Exception")
local AllBinaryLayerManager = java_lazy("org.allbinary.layer.AllBinaryLayerManager")
local StringUtil = java_lazy("org.allbinary.logic.string.StringUtil")
local PlayerGameInputCompositeInterface = require("org.allbinary.game.input.PlayerGameInputCompositeInterface")
local NoPlayerGameInput = java_lazy("org.allbinary.game.input.NoPlayerGameInput")
local PlayerGameInput = java_lazy("org.allbinary.game.input.PlayerGameInput")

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

-- class table NullPlayerGameInputComposite is declared before the requires
NullPlayerGameInputComposite.__index = NullPlayerGameInputComposite
NullPlayerGameInputComposite.className = "NullPlayerGameInputComposite"
NullPlayerGameInputComposite.javaClassName = "org.allbinary.game.input.NullPlayerGameInputComposite"
NullPlayerGameInputComposite.java_implements = " PlayerGameInputCompositeInterface "
NullPlayerGameInputComposite.java_interfaces = function() return {PlayerGameInputCompositeInterface} end

function NullPlayerGameInputComposite._jinit(self)
    return self
end

function NullPlayerGameInputComposite.new()
    return NullPlayerGameInputComposite._jinit(setmetatable({}, NullPlayerGameInputComposite))
end


function NullPlayerGameInputComposite:getName()
        return StringUtil.getInstance().EMPTY_STRING
end


-- throws Exception
function NullPlayerGameInputComposite:processInput(layerManager)
end


function NullPlayerGameInputComposite:initInputProcessors()
end


function NullPlayerGameInputComposite:getPlayerGameInput()
        return NoPlayerGameInput.getInstance()
end

NullPlayerGameInputComposite.NULL_PLAYER_GAME_INPUT_COMPOSITE = NullPlayerGameInputComposite.new()

return NullPlayerGameInputComposite


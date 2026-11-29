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
-- package org.allbinary.game

local PlayerTypesFactory = {}
JR.loaded["org.allbinary.game.PlayerTypesFactory"] = PlayerTypesFactory

require("java.lang.String")
local java_lazy, java_real = JR.java_lazy, JR.java_real

local PlayerType = java_lazy("org.allbinary.game.PlayerType")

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

-- class table PlayerTypesFactory is declared before the requires
PlayerTypesFactory.__index = PlayerTypesFactory
PlayerTypesFactory.className = "PlayerTypesFactory"
PlayerTypesFactory.javaClassName = "org.allbinary.game.PlayerTypesFactory"

function PlayerTypesFactory:_init_fields()
    self.PLAYER_TYPE_ONE = PlayerType.new("Player Type One", 0)
    self.PLAYER_TYPE_TWO = PlayerType.new("Player Type Two", 1)
    self.PLAYER_TYPE_THREE = PlayerType.new("Player Type Three", 2)
end

function PlayerTypesFactory._jinit(self)
    PlayerTypesFactory._init_fields(self)
    return self
end

function PlayerTypesFactory.new()
    return PlayerTypesFactory._jinit(setmetatable({}, PlayerTypesFactory))
end


function PlayerTypesFactory.getInstance()
        return PlayerTypesFactory.SINGLETON
end

PlayerTypesFactory.SINGLETON = PlayerTypesFactory.new()

return PlayerTypesFactory


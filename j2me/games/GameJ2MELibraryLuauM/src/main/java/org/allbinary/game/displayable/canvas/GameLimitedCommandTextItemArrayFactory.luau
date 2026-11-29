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
-- package org.allbinary.game.displayable.canvas

local GameLimitedCommandTextItemArrayFactory = {}
JR.loaded["org.allbinary.game.displayable.canvas.GameLimitedCommandTextItemArrayFactory"] = GameLimitedCommandTextItemArrayFactory

require("java.lang.String")
local java_lazy, java_real = JR.java_lazy, JR.java_real

local CommandTextItemArrayFactory = java_lazy("org.allbinary.graphics.form.item.CommandTextItemArrayFactory")
local LimitCommandsVisitor = java_lazy("org.allbinary.graphics.form.item.LimitCommandsVisitor")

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

-- class table GameLimitedCommandTextItemArrayFactory is declared before the requires
GameLimitedCommandTextItemArrayFactory.__index = GameLimitedCommandTextItemArrayFactory
GameLimitedCommandTextItemArrayFactory.className = "GameLimitedCommandTextItemArrayFactory"
GameLimitedCommandTextItemArrayFactory.javaClassName = "org.allbinary.game.displayable.canvas.GameLimitedCommandTextItemArrayFactory"

function GameLimitedCommandTextItemArrayFactory:_init_fields()
    self.commandTextItemArrayFactory = CommandTextItemArrayFactory.new(LimitCommandsVisitor.new())
end

function GameLimitedCommandTextItemArrayFactory._jinit(self)
    GameLimitedCommandTextItemArrayFactory._init_fields(self)
    return self
end

function GameLimitedCommandTextItemArrayFactory.new()
    return GameLimitedCommandTextItemArrayFactory._jinit(setmetatable({}, GameLimitedCommandTextItemArrayFactory))
end


function GameLimitedCommandTextItemArrayFactory.getInstance()
        return GameLimitedCommandTextItemArrayFactory.instance_f
end


function GameLimitedCommandTextItemArrayFactory:getCommandTextItemArrayFactory()
        return self.commandTextItemArrayFactory
end

GameLimitedCommandTextItemArrayFactory.instance_f = GameLimitedCommandTextItemArrayFactory.new()

return GameLimitedCommandTextItemArrayFactory


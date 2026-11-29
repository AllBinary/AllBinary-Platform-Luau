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
-- package org.allbinary.game.score

local HighScoresCanvasChangeLevelInputProcessorFactory = {}
JR.loaded["org.allbinary.game.score.HighScoresCanvasChangeLevelInputProcessorFactory"] = HighScoresCanvasChangeLevelInputProcessorFactory

require("java.lang.String")
local java_lazy, java_real = JR.java_lazy, JR.java_real

local HighScoresCanvas = java_lazy("org.allbinary.game.score.displayable.HighScoresCanvas")
local HighScoresCanvasInputProcessorFactoryInterface = require("org.allbinary.game.score.HighScoresCanvasInputProcessorFactoryInterface")
local HighScoresCanvasInputProcessor = java_lazy("org.allbinary.game.score.HighScoresCanvasInputProcessor")
local HighScoresCanvasLevelChangeInputProcessor = java_lazy("org.allbinary.game.score.HighScoresCanvasLevelChangeInputProcessor")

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

-- class table HighScoresCanvasChangeLevelInputProcessorFactory is declared before the requires
HighScoresCanvasChangeLevelInputProcessorFactory.__index = HighScoresCanvasChangeLevelInputProcessorFactory
HighScoresCanvasChangeLevelInputProcessorFactory.className = "HighScoresCanvasChangeLevelInputProcessorFactory"
HighScoresCanvasChangeLevelInputProcessorFactory.javaClassName = "org.allbinary.game.score.HighScoresCanvasChangeLevelInputProcessorFactory"
HighScoresCanvasChangeLevelInputProcessorFactory.java_implements = " HighScoresCanvasInputProcessorFactoryInterface "
HighScoresCanvasChangeLevelInputProcessorFactory.java_interfaces = function() return {HighScoresCanvasInputProcessorFactoryInterface} end

function HighScoresCanvasChangeLevelInputProcessorFactory._jinit(self)
    return self
end

function HighScoresCanvasChangeLevelInputProcessorFactory.new()
    return HighScoresCanvasChangeLevelInputProcessorFactory._jinit(setmetatable({}, HighScoresCanvasChangeLevelInputProcessorFactory))
end


function HighScoresCanvasChangeLevelInputProcessorFactory:getInstance(highScoresCanvas)
        return HighScoresCanvasLevelChangeInputProcessor.new(highScoresCanvas)
end

return HighScoresCanvasChangeLevelInputProcessorFactory


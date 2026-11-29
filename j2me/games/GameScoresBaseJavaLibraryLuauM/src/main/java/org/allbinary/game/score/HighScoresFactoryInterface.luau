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

local HighScoresFactoryInterface = {}
JR.loaded["org.allbinary.game.score.HighScoresFactoryInterface"] = HighScoresFactoryInterface

require("java.lang.String")
local java_lazy, java_real = JR.java_lazy, JR.java_real

local GameInfo = java_lazy("org.allbinary.game.GameInfo")
local HighScoresHelperBaseInterface = java_lazy("org.allbinary.game.score.HighScoresHelperBaseInterface")
local HighScoresResultsListener = java_lazy("org.allbinary.game.score.HighScoresResultsListener")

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
-- class table HighScoresFactoryInterface is declared before the requires
HighScoresFactoryInterface.__index = HighScoresFactoryInterface
HighScoresFactoryInterface.className = "HighScoresFactoryInterface"
HighScoresFactoryInterface.javaClassName = "org.allbinary.game.score.HighScoresFactoryInterface"


function HighScoresFactoryInterface:fetchHighScores(gameInfo, highScoresResultsListener)
    error("abstract method fetchHighScores")
end


function HighScoresFactoryInterface:fetchHighScoresPreload(gameInfo, highScoresResultsListener, preload)
    error("abstract method fetchHighScoresPreload")
end


function HighScoresFactoryInterface:createHighScoresHelper()
    error("abstract method createHighScoresHelper")
end

return HighScoresFactoryInterface


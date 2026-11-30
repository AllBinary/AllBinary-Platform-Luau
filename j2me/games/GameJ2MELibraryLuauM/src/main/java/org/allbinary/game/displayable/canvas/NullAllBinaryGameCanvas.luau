--!nonstrict
local JR = require(("../../../../../allbinary_java"))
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
-- package org.allbinary.game.displayable.canvas

local NullAllBinaryGameCanvas = {}
JR.loaded["org.allbinary.game.displayable.canvas.NullAllBinaryGameCanvas"] = NullAllBinaryGameCanvas

require("java.lang.String")
local java_lazy, java_real = JR.java_lazy, JR.java_real

local RuntimeException = JR.java_lazy("java.lang.RuntimeException")
local Command = java_lazy("javax.microedition.lcdui.Command")
local CommandListener = java_lazy("javax.microedition.lcdui.CommandListener")
local AllBinaryGameLayerManager = java_lazy("org.allbinary.game.layer.AllBinaryGameLayerManager")
local AllBinaryGameCanvasInterface = require("org.allbinary.game.displayable.canvas.AllBinaryGameCanvasInterface")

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

-- class table NullAllBinaryGameCanvas is declared before the requires
NullAllBinaryGameCanvas.__index = NullAllBinaryGameCanvas
NullAllBinaryGameCanvas.className = "NullAllBinaryGameCanvas"
NullAllBinaryGameCanvas.javaClassName = "org.allbinary.game.displayable.canvas.NullAllBinaryGameCanvas"
NullAllBinaryGameCanvas.java_implements = " AllBinaryGameCanvasInterface "
NullAllBinaryGameCanvas.java_interfaces = function() return {AllBinaryGameCanvasInterface} end

function NullAllBinaryGameCanvas._jinit(self)
    return self
end

function NullAllBinaryGameCanvas.new()
    return NullAllBinaryGameCanvas._jinit(setmetatable({}, NullAllBinaryGameCanvas))
end


function NullAllBinaryGameCanvas:getLayerManager()
        error(require("java.lang.RuntimeException").new(), 0)
end


function NullAllBinaryGameCanvas:addCommand(cmd)
        error(require("java.lang.RuntimeException").new(), 0)
end


function NullAllBinaryGameCanvas:getHeight()
        error(require("java.lang.RuntimeException").new(), 0)
end


function NullAllBinaryGameCanvas:getWidth()
        error(require("java.lang.RuntimeException").new(), 0)
end


function NullAllBinaryGameCanvas:removeCommand(cmd)
        error(require("java.lang.RuntimeException").new(), 0)
end


function NullAllBinaryGameCanvas:setCommandListener(l)
        error(require("java.lang.RuntimeException").new(), 0)
end

NullAllBinaryGameCanvas.NULL_ALLBINARY_GAME_CANVAS = NullAllBinaryGameCanvas.new()

return NullAllBinaryGameCanvas


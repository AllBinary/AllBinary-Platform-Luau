--!nonstrict
local JR = require(("../../../allbinary_java"))
local require, math, io, collectgarbage, string = JR.require, JR.math, JR.io, JR.collectgarbage, JR.string
-- Generated Code Do Not Modify
-- package org.allbinary.view

local AllBinaryMidletViewInterface = {}
JR.loaded["org.allbinary.view.AllBinaryMidletViewInterface"] = AllBinaryMidletViewInterface

require("java.lang.String")
local java_lazy, java_real = JR.java_lazy, JR.java_real

local GameInitializedListenerInterface = require("org.allbinary.game.configuration.event.GameInitializedListenerInterface")
local DemoGameMidletEventListener = require("org.allbinary.game.midlet.DemoGameMidletEventListener")
local MidletCompositeInterface = require("org.allbinary.midlet.MidletCompositeInterface")
local EmulatorViewInterface = require("org.allbinary.view.EmulatorViewInterface")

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
-- class table AllBinaryMidletViewInterface is declared before the requires
AllBinaryMidletViewInterface.__index = AllBinaryMidletViewInterface
AllBinaryMidletViewInterface.className = "AllBinaryMidletViewInterface"
AllBinaryMidletViewInterface.javaClassName = "org.allbinary.view.AllBinaryMidletViewInterface"
setmetatable(AllBinaryMidletViewInterface, {__index = MidletCompositeInterface})
AllBinaryMidletViewInterface.java_interfaces = function() return {MidletCompositeInterface, EmulatorViewInterface, DemoGameMidletEventListener, GameInitializedListenerInterface} end


function AllBinaryMidletViewInterface:onResume()
    error("abstract method onResume")
end


function AllBinaryMidletViewInterface:onPause()
    error("abstract method onPause")
end


function AllBinaryMidletViewInterface:onDestroy()
    error("abstract method onDestroy")
end

return AllBinaryMidletViewInterface


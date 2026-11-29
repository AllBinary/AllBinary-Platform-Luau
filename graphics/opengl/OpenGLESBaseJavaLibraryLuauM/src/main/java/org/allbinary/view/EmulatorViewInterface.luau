--!nonstrict
local JR = require(("../../../allbinary_java"))
local require, math, io, collectgarbage, string = JR.require, JR.math, JR.io, JR.collectgarbage, JR.string
-- Generated Code Do Not Modify
-- package org.allbinary.view

local EmulatorViewInterface = {}
JR.loaded["org.allbinary.view.EmulatorViewInterface"] = EmulatorViewInterface

require("java.lang.String")
local java_lazy, java_real = JR.java_lazy, JR.java_real

local Displayable = java_lazy("javax.microedition.lcdui.Displayable")
local MIDlet = java_lazy("javax.microedition.midlet.MIDlet")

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
-- class table EmulatorViewInterface is declared before the requires
EmulatorViewInterface.__index = EmulatorViewInterface
EmulatorViewInterface.className = "EmulatorViewInterface"
EmulatorViewInterface.javaClassName = "org.allbinary.view.EmulatorViewInterface"


function EmulatorViewInterface:setMidlet(midlet)
    error("abstract method setMidlet")
end


function EmulatorViewInterface:onEmulatorInitComplete(midletActivity)
    error("abstract method onEmulatorInitComplete")
end


function EmulatorViewInterface:onSetDisplayable(displayable)
    error("abstract method onSetDisplayable")
end

return EmulatorViewInterface


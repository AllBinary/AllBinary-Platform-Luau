--!nonstrict
local JR = require(("../../../../allbinary_java"))
local require, math, io, collectgarbage, string = JR.require, JR.math, JR.io, JR.collectgarbage, JR.string
-- Generated Code Do Not Modify
-- package org.allbinary.game.input

local CompleteMotionGestureInputEventListener = {}
JR.loaded["org.allbinary.game.input.CompleteMotionGestureInputEventListener"] = CompleteMotionGestureInputEventListener

require("java.lang.String")
local java_lazy, java_real = JR.java_lazy, JR.java_real

local AllBinaryEventObject = java_lazy("org.allbinary.logic.util.event.AllBinaryEventObject")
local CompleteMotionGestureInputEventListenerInterface = require("org.allbinary.game.input.CompleteMotionGestureInputEventListenerInterface")
local CompleteMotionGestureInputEvent = java_lazy("org.allbinary.game.input.CompleteMotionGestureInputEvent")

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

-- class table CompleteMotionGestureInputEventListener is declared before the requires
CompleteMotionGestureInputEventListener.__index = CompleteMotionGestureInputEventListener
CompleteMotionGestureInputEventListener.className = "CompleteMotionGestureInputEventListener"
CompleteMotionGestureInputEventListener.javaClassName = "org.allbinary.game.input.CompleteMotionGestureInputEventListener"
CompleteMotionGestureInputEventListener.java_implements = " CompleteMotionGestureInputEventListenerInterface "
CompleteMotionGestureInputEventListener.java_interfaces = function() return {CompleteMotionGestureInputEventListenerInterface} end

function CompleteMotionGestureInputEventListener._jinit(self)
    return self
end

function CompleteMotionGestureInputEventListener.new()
    return CompleteMotionGestureInputEventListener._jinit(setmetatable({}, CompleteMotionGestureInputEventListener))
end


function CompleteMotionGestureInputEventListener:onEvent(eventObject)
end


function CompleteMotionGestureInputEventListener:onCompleteMotionGestureInputEvent(completeMotionGestureInputEvent)
end

return CompleteMotionGestureInputEventListener


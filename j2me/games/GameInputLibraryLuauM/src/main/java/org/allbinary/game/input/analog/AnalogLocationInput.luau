--!nonstrict
local JR = require(("../../../../../allbinary_java"))
local require, math, io, collectgarbage, string = JR.require, JR.math, JR.io, JR.collectgarbage, JR.string
-- Generated Code Do Not Modify
-- package org.allbinary.game.input.analog

local AnalogLocationInput = {}
JR.loaded["org.allbinary.game.input.analog.AnalogLocationInput"] = AnalogLocationInput

require("java.lang.String")
local java_lazy, java_real = JR.java_lazy, JR.java_real

local CustomGPoint = java_lazy("org.allbinary.graphics.CustomGPoint")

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

-- class table AnalogLocationInput is declared before the requires
AnalogLocationInput.__index = AnalogLocationInput
AnalogLocationInput.className = "AnalogLocationInput"
AnalogLocationInput.javaClassName = "org.allbinary.game.input.analog.AnalogLocationInput"

function AnalogLocationInput:_init_fields()
    if self.playerId == nil then self.playerId = nil end
    if self.customGPoint == nil then self.customGPoint = nil end
    if self.rz == nil then self.rz = 0 end
    if self.rightTrigger == nil then self.rightTrigger = 0 end
    if self.leftTrigger == nil then self.leftTrigger = 0 end
end


function AnalogLocationInput._jinit(self, playerId)
    AnalogLocationInput._init_fields(self)
        self.playerId = playerId
        self.customGPoint = CustomGPoint.new(0, 0, 0)
    return self
end

function AnalogLocationInput.new(...)
    local self = setmetatable({}, AnalogLocationInput)
    AnalogLocationInput._jinit(self, ...)
    return self
end


function AnalogLocationInput:getPlayerId()
        return self.playerId
end


function AnalogLocationInput:getCustomGPoint()
        return self.customGPoint
end


function AnalogLocationInput:getRz()
        return self.rz
end


function AnalogLocationInput:setRz(rz)
        self.rz = rz
end


function AnalogLocationInput:getRightTrigger()
        return self.rightTrigger
end


function AnalogLocationInput:setRightTrigger(rightTrigger)
        self.rightTrigger = rightTrigger
end


function AnalogLocationInput:getLeftTrigger()
        return self.leftTrigger
end


function AnalogLocationInput:setLeftTrigger(leftTrigger)
        self.leftTrigger = leftTrigger
end

AnalogLocationInput.NULL_ANALOG_LOCATION_INPUT = AnalogLocationInput.new(-1)

return AnalogLocationInput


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
-- package org.allbinary.input.motion

local CompleteMotionGestureInputToGameMotionGestureInput = {}
JR.loaded["org.allbinary.input.motion.CompleteMotionGestureInputToGameMotionGestureInput"] = CompleteMotionGestureInputToGameMotionGestureInput

require("java.lang.String")
local java_lazy, java_real = JR.java_lazy, JR.java_real

local PreLogUtil = java_lazy("org.allbinary.logic.communication.log.PreLogUtil")
local CommonStrings = java_lazy("org.allbinary.string.CommonStrings")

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

-- class table CompleteMotionGestureInputToGameMotionGestureInput is declared before the requires
CompleteMotionGestureInputToGameMotionGestureInput.__index = CompleteMotionGestureInputToGameMotionGestureInput
CompleteMotionGestureInputToGameMotionGestureInput.className = "CompleteMotionGestureInputToGameMotionGestureInput"
CompleteMotionGestureInputToGameMotionGestureInput.javaClassName = "org.allbinary.input.motion.CompleteMotionGestureInputToGameMotionGestureInput"

function CompleteMotionGestureInputToGameMotionGestureInput:_init_fields()
    self.commonStrings = CommonStrings.getInstance()
end

function CompleteMotionGestureInputToGameMotionGestureInput._jinit(self)
    CompleteMotionGestureInputToGameMotionGestureInput._init_fields(self)
    return self
end

function CompleteMotionGestureInputToGameMotionGestureInput.new()
    return CompleteMotionGestureInputToGameMotionGestureInput._jinit(setmetatable({}, CompleteMotionGestureInputToGameMotionGestureInput))
end


function CompleteMotionGestureInputToGameMotionGestureInput.getInstance()
        return CompleteMotionGestureInputToGameMotionGestureInput.instance_f
end


function CompleteMotionGestureInputToGameMotionGestureInput:init()
        PreLogUtil.put("No Touch Button = No Compound Motion Gestures", self, self.commonStrings.INIT)
end

CompleteMotionGestureInputToGameMotionGestureInput.instance_f = CompleteMotionGestureInputToGameMotionGestureInput.new()

return CompleteMotionGestureInputToGameMotionGestureInput


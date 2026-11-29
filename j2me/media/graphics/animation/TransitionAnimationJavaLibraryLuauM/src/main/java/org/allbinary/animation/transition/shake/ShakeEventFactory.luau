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
-- package org.allbinary.animation.transition.shake

local ShakeEventFactory = {}
JR.loaded["org.allbinary.animation.transition.shake.ShakeEventFactory"] = ShakeEventFactory

require("java.lang.String")
local java_lazy, java_real = JR.java_lazy, JR.java_real

local ShakeEvent = java_lazy("org.allbinary.animation.transition.shake.ShakeEvent")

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

-- class table ShakeEventFactory is declared before the requires
ShakeEventFactory.__index = ShakeEventFactory
ShakeEventFactory.className = "ShakeEventFactory"
ShakeEventFactory.javaClassName = "org.allbinary.animation.transition.shake.ShakeEventFactory"

function ShakeEventFactory:_init_fields()
    self.MICRO = ShakeEvent.new()
    self.SMALL = ShakeEvent.new()
    self.MEDIUM = ShakeEvent.new()
    self.LARGE = ShakeEvent.new()
end

function ShakeEventFactory._jinit(self)
    ShakeEventFactory._init_fields(self)
    return self
end

function ShakeEventFactory.new()
    return ShakeEventFactory._jinit(setmetatable({}, ShakeEventFactory))
end


function ShakeEventFactory.getInstance()
        return ShakeEventFactory.instance_f
end


function ShakeEventFactory:init()
end

ShakeEventFactory.instance_f = ShakeEventFactory.new()

return ShakeEventFactory


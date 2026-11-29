--!nonstrict
local JR = require(("../../../allbinary_java"))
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
-- package org.allbinary.emulator

local InitEmulatorFactory = {}
JR.loaded["org.allbinary.emulator.InitEmulatorFactory"] = InitEmulatorFactory

require("java.lang.String")
local java_lazy, java_real = JR.java_lazy, JR.java_real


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

-- class table InitEmulatorFactory is declared before the requires
InitEmulatorFactory.__index = InitEmulatorFactory
InitEmulatorFactory.className = "InitEmulatorFactory"
InitEmulatorFactory.javaClassName = "org.allbinary.emulator.InitEmulatorFactory"

function InitEmulatorFactory:_init_fields()
    self.initEmulator = false
end

function InitEmulatorFactory._jinit(self)
    InitEmulatorFactory._init_fields(self)
    return self
end

function InitEmulatorFactory.new()
    return InitEmulatorFactory._jinit(setmetatable({}, InitEmulatorFactory))
end


function InitEmulatorFactory.getInstance()
        return InitEmulatorFactory.instance_f
end


function InitEmulatorFactory:setInitEmulator(initEmulator)
        self.initEmulator = initEmulator
end


function InitEmulatorFactory:isInitEmulator()
        return self.initEmulator
end

InitEmulatorFactory.instance_f = InitEmulatorFactory.new()

return InitEmulatorFactory


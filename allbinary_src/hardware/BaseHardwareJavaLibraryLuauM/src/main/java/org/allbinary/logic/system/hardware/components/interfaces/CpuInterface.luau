--!nonstrict
local JR = require(("../../../../../../../allbinary_java"))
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
-- package org.allbinary.logic.system.hardware.components.interfaces

local CpuInterface = {}
JR.loaded["org.allbinary.logic.system.hardware.components.interfaces.CpuInterface"] = CpuInterface

require("java.lang.String")
local java_lazy, java_real = JR.java_lazy, JR.java_real

local String = JR.java_lazy("java.lang.String")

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
-- class table CpuInterface is declared before the requires
CpuInterface.__index = CpuInterface
CpuInterface.className = "CpuInterface"
CpuInterface.javaClassName = "org.allbinary.logic.system.hardware.components.interfaces.CpuInterface"


function CpuInterface:getProcessor()
    error("abstract method getProcessor")
end


function CpuInterface:getVendorId()
    error("abstract method getVendorId")
end


function CpuInterface:getCpuFamily()
    error("abstract method getCpuFamily")
end


function CpuInterface:getModel()
    error("abstract method getModel")
end


function CpuInterface:getModelName()
    error("abstract method getModelName")
end


function CpuInterface:getStepping()
    error("abstract method getStepping")
end


function CpuInterface:getCpuSpeed()
    error("abstract method getCpuSpeed")
end


function CpuInterface:getCacheSize()
    error("abstract method getCacheSize")
end


function CpuInterface:compareTo(cpuInterface)
    error("abstract method compareTo")
end

return CpuInterface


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
-- package org.allbinary.graphics.opengles.shader

local ModelViewProjection = {}
JR.loaded["org.allbinary.graphics.opengles.shader.ModelViewProjection"] = ModelViewProjection

require("java.lang.String")
local java_lazy, java_real = JR.java_lazy, JR.java_real

local NullUtil = java_lazy("org.allbinary.logic.NullUtil")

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

-- class table ModelViewProjection is declared before the requires
ModelViewProjection.__index = ModelViewProjection
ModelViewProjection.className = "ModelViewProjection"
ModelViewProjection.javaClassName = "org.allbinary.graphics.opengles.shader.ModelViewProjection"

function ModelViewProjection._jinit(self)
    return self
end

function ModelViewProjection.new()
    return ModelViewProjection._jinit(setmetatable({}, ModelViewProjection))
end


function ModelViewProjection.getInstance()
        return ModelViewProjection.instance_f
end


function ModelViewProjection:get()
        return NullUtil.getInstance().NULL_FLOAT_ARRAY
end

ModelViewProjection.instance_f = ModelViewProjection.new()

return ModelViewProjection


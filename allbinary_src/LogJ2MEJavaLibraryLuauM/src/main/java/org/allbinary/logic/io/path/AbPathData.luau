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
-- package org.allbinary.logic.io.path

local AbPathData = {}
JR.loaded["org.allbinary.logic.io.path.AbPathData"] = AbPathData

require("java.lang.String")
local java_lazy, java_real = JR.java_lazy, JR.java_real

local String = JR.java_lazy("java.lang.String")
local FilePathData = java_lazy("org.allbinary.logic.io.file.FilePathData")
local StringUtil = java_lazy("org.allbinary.logic.string.StringUtil")
local CommonSeps = java_lazy("org.allbinary.string.CommonSeps")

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

-- class table AbPathData is declared before the requires
AbPathData.__index = AbPathData
AbPathData.className = "AbPathData"
AbPathData.javaClassName = "org.allbinary.logic.io.path.AbPathData"

function AbPathData:_init_fields()
    self.EXTENSION_SEP = CommonSeps.getInstance().PERIOD
    self.SEPARATORCHAR = "/"
    self.SEPARATOR = CommonSeps.getInstance().FORWARD_SLASH
end


function AbPathData.getInstance()
        return AbPathData.instance_f
end


function AbPathData._jinit(self)
    AbPathData._init_fields(self)
    return self
end

function AbPathData.new(...)
    local self = setmetatable({}, AbPathData)
    AbPathData._jinit(self, ...)
    return self
end

AbPathData.instance_f = AbPathData.new()

return AbPathData


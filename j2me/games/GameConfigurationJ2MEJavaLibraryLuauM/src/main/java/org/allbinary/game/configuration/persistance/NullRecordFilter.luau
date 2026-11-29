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
-- package org.allbinary.game.configuration.persistance

local NullRecordFilter = {}
JR.loaded["org.allbinary.game.configuration.persistance.NullRecordFilter"] = NullRecordFilter

require("java.lang.String")
local java_lazy, java_real = JR.java_lazy, JR.java_real

local RecordFilter = java_lazy("javax.microedition.rms.RecordFilter")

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

-- class table NullRecordFilter is declared before the requires
NullRecordFilter.__index = NullRecordFilter
NullRecordFilter.className = "NullRecordFilter"
NullRecordFilter.javaClassName = "org.allbinary.game.configuration.persistance.NullRecordFilter"
NullRecordFilter.java_implements = " RecordFilter "
NullRecordFilter.java_interfaces = function() return {RecordFilter} end

function NullRecordFilter._jinit(self)
    return self
end

function NullRecordFilter.new()
    return NullRecordFilter._jinit(setmetatable({}, NullRecordFilter))
end


function NullRecordFilter:matches(candidate)
        return true
end

NullRecordFilter.NULL_RECORD_FILTER = NullRecordFilter.new()

return NullRecordFilter


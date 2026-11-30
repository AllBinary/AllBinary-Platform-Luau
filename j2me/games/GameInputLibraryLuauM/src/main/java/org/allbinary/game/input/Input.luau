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
-- package org.allbinary.game.input

local Input = {}
JR.loaded["org.allbinary.game.input.Input"] = Input

require("java.lang.String")
local java_lazy, java_real = JR.java_lazy, JR.java_real

local String = JR.java_lazy("java.lang.String")
local StringMaker = java_lazy("org.allbinary.logic.string.StringMaker")
local StringUtil = java_lazy("org.allbinary.logic.string.StringUtil")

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

-- class table Input is declared before the requires
Input.__index = Input
Input.className = "Input"
Input.javaClassName = "org.allbinary.game.input.Input"

function Input:_init_fields()
    if self.id == nil then self.id = 0 end
    self.name_f = StringUtil.getInstance().EMPTY_STRING
end


function Input._jinit(self, id, name)
    Input._init_fields(self)
        self:setId(id)
        self:setName(name)
    return self
end

function Input.new(...)
    local self = setmetatable({}, Input)
    Input._jinit(self, ...)
    return self
end


function Input:getId()
        return self.id
end


function Input:setId(key)
        self.id = key
end


function Input:getName()
        return self.name_f
end


function Input:setName(keyName)
        self.name_f = keyName
end


function Input:toString()
        local stringBuffer = StringMaker.new()
        stringBuffer:append("Name: ")
        stringBuffer:append(self:getName())
        stringBuffer:append(" Id: ")
        stringBuffer:appendint(self:getId())
        return tostring(stringBuffer)
end
Input.__tostring = function(self) return self:toString() end

return Input


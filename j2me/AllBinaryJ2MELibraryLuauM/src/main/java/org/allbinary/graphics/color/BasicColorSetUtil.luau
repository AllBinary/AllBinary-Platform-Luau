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
-- package org.allbinary.graphics.color

local BasicColorSetUtil = {}
JR.loaded["org.allbinary.graphics.color.BasicColorSetUtil"] = BasicColorSetUtil

require("java.lang.String")
local java_lazy, java_real = JR.java_lazy, JR.java_real

local Graphics = java_lazy("javax.microedition.lcdui.Graphics")
local BasicColor = java_lazy("org.allbinary.graphics.color.BasicColor")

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

-- class table BasicColorSetUtil is declared before the requires
BasicColorSetUtil.__index = BasicColorSetUtil
BasicColorSetUtil.className = "BasicColorSetUtil"
BasicColorSetUtil.javaClassName = "org.allbinary.graphics.color.BasicColorSetUtil"


function BasicColorSetUtil.getInstance()
        return BasicColorSetUtil.instance_f
end


function BasicColorSetUtil._jinit(self)
    return self
end

function BasicColorSetUtil.new(...)
    local self = setmetatable({}, BasicColorSetUtil)
    BasicColorSetUtil._jinit(self, ...)
    return self
end


function BasicColorSetUtil:setBasicColorP(graphics, basicColor)
        graphics:setColor(require("allbinary_java").number_value(basicColor, "intValue"))
end


function BasicColorSetUtil:setBasicColorP3(graphics, basicColor, value)
        graphics:setColor(value)
end

BasicColorSetUtil.instance_f = BasicColorSetUtil.new()

return BasicColorSetUtil


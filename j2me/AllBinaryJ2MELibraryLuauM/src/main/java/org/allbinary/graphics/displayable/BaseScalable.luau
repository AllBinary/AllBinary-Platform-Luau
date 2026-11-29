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
-- package org.allbinary.graphics.displayable

local BaseScalable = {}
JR.loaded["org.allbinary.graphics.displayable.BaseScalable"] = BaseScalable

require("java.lang.String")
local java_lazy, java_real = JR.java_lazy, JR.java_real

local ScalableListener = require("org.allbinary.graphics.displayable.ScalableListener")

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

-- class table BaseScalable is declared before the requires
BaseScalable.__index = BaseScalable
BaseScalable.className = "BaseScalable"
BaseScalable.javaClassName = "org.allbinary.graphics.displayable.BaseScalable"
BaseScalable.java_implements = " ScalableListener "
BaseScalable.java_interfaces = function() return {ScalableListener} end

function BaseScalable._jinit(self)
    return self
end

function BaseScalable.new()
    return BaseScalable._jinit(setmetatable({}, BaseScalable))
end


function BaseScalable:getRatio(ratio)
        return 1.0
end


function BaseScalable:getLeft(xOffset)
        return -1
end


function BaseScalable:getTop(yOffset)
        return -1
end


function BaseScalable:scale(ratio)
end

return BaseScalable


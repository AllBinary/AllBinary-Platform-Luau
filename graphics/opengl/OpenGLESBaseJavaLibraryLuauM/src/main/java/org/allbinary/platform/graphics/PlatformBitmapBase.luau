--!nonstrict
local JR = require(("../../../../allbinary_java"))
local require, math, io, collectgarbage, string = JR.require, JR.math, JR.io, JR.collectgarbage, JR.string
-- 
-- AllBinary Open License Version 1 
-- Copyright (c) 2022 AllBinary 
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
-- package org.allbinary.platform.graphics

local PlatformBitmapBase = {}
JR.loaded["org.allbinary.platform.graphics.PlatformBitmapBase"] = PlatformBitmapBase

require("java.lang.String")
local java_lazy, java_real = JR.java_lazy, JR.java_real

local Image = java_lazy("javax.microedition.lcdui.Image")
local NullImage = java_lazy("javax.microedition.lcdui.NullImage")
local BasicColor = java_lazy("org.allbinary.graphics.color.BasicColor")
local BasicColorFactory = java_lazy("org.allbinary.graphics.color.BasicColorFactory")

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

-- class table PlatformBitmapBase is declared before the requires
PlatformBitmapBase.__index = PlatformBitmapBase
PlatformBitmapBase.className = "PlatformBitmapBase"
PlatformBitmapBase.javaClassName = "org.allbinary.platform.graphics.PlatformBitmapBase"

function PlatformBitmapBase:_init_fields()
    self.alpha = 255
    self.basicColor = BasicColorFactory.getInstance().NULL_COLOR
end

function PlatformBitmapBase._jinit(self)
    PlatformBitmapBase._init_fields(self)
    return self
end

function PlatformBitmapBase.new()
    return PlatformBitmapBase._jinit(setmetatable({}, PlatformBitmapBase))
end


function PlatformBitmapBase:getWidth()
        return 0
end


function PlatformBitmapBase:getHeight()
        return 0
end


function PlatformBitmapBase:getImage()
        return NullImage.NULL_IMAGE
end

PlatformBitmapBase.NULL_PLATFORM_BITMAP_BASE = PlatformBitmapBase.new()

return PlatformBitmapBase


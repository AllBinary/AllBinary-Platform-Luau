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
-- package org.allbinary.image

local ImageCacheFactory = {}
JR.loaded["org.allbinary.image.ImageCacheFactory"] = ImageCacheFactory

require("java.lang.String")
local java_lazy, java_real = JR.java_lazy, JR.java_real

local ImageCache = java_lazy("org.allbinary.image.ImageCache")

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

-- class table ImageCacheFactory is declared before the requires
ImageCacheFactory.__index = ImageCacheFactory
ImageCacheFactory.className = "ImageCacheFactory"
ImageCacheFactory.javaClassName = "org.allbinary.image.ImageCacheFactory"

function ImageCacheFactory._jinit(self)
    return self
end

function ImageCacheFactory.new()
    return ImageCacheFactory._jinit(setmetatable({}, ImageCacheFactory))
end


function ImageCacheFactory.getInstance()
        return ImageCacheFactory.IMAGE_CACHE
end


function ImageCacheFactory.init()
end

ImageCacheFactory.IMAGE_CACHE = ImageCache.new()

return ImageCacheFactory


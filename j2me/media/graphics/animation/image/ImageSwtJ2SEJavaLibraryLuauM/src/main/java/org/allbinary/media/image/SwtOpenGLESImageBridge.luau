--!nonstrict
local JR = require(("../../../../allbinary_java"))
local require, math, io, collectgarbage, string = JR.require, JR.math, JR.io, JR.collectgarbage, JR.string
-- Generated Code Do Not Modify
-- package org.allbinary.media.image

local SwtOpenGLESImageBridge = {}
JR.loaded["org.allbinary.media.image.SwtOpenGLESImageBridge"] = SwtOpenGLESImageBridge

require("java.lang.String")
local java_lazy, java_real = JR.java_lazy, JR.java_real

local Image = java_lazy("javax.microedition.lcdui.Image")
local OpenGLUtil = java_lazy("org.allbinary.graphics.opengles.OpenGLUtil")
local OpenGLESImage = java_lazy("org.allbinary.image.opengles.OpenGLESImage")
local OpenGLESImageExclusionUtil = java_lazy("org.allbinary.image.opengles.OpenGLESImageExclusionUtil")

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

-- Shares image operations between the SWT and OpenGL implementations. 
-- class table SwtOpenGLESImageBridge is declared before the requires
SwtOpenGLESImageBridge.__index = SwtOpenGLESImageBridge
SwtOpenGLESImageBridge.className = "SwtOpenGLESImageBridge"
SwtOpenGLESImageBridge.javaClassName = "org.allbinary.media.image.SwtOpenGLESImageBridge"


function SwtOpenGLESImageBridge._jinit(self)
    return self
end

function SwtOpenGLESImageBridge.new(...)
    local self = setmetatable({}, SwtOpenGLESImageBridge)
    SwtOpenGLESImageBridge._jinit(self, ...)
    return self
end


function SwtOpenGLESImageBridge.addImage(util, image)
        return util:addImage(image)
end


function SwtOpenGLESImageBridge.isCustomScaling(util, image)
        return util:isCustomScaling(image)
end


function SwtOpenGLESImageBridge.getOpenGLESImage(image)
        return image
end


function SwtOpenGLESImageBridge.getBitmapImage(image)
        return image.openGLBitmap:getImage()
end


function SwtOpenGLESImageBridge.asImage(image)
        return image
end

return SwtOpenGLESImageBridge


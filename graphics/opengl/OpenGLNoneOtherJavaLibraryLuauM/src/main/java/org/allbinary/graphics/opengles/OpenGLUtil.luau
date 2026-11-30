--!nonstrict
local JR = require(("../../../../allbinary_java"))
local require, math, io, collectgarbage, string = JR.require, JR.math, JR.io, JR.collectgarbage, JR.string
-- Generated Code Do Not Modify
-- package org.allbinary.graphics.opengles

local OpenGLUtil = {}
JR.loaded["org.allbinary.graphics.opengles.OpenGLUtil"] = OpenGLUtil

require("java.lang.String")
local java_lazy, java_real = JR.java_lazy, JR.java_real

local Runnable = JR.java_lazy("java.lang.Runnable")
local Image = java_lazy("javax.microedition.lcdui.Image")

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

-- class table OpenGLUtil is declared before the requires
OpenGLUtil.__index = OpenGLUtil
OpenGLUtil.className = "OpenGLUtil"
OpenGLUtil.javaClassName = "org.allbinary.graphics.opengles.OpenGLUtil"

function OpenGLUtil._jinit(self)
    return self
end

function OpenGLUtil.new()
    return OpenGLUtil._jinit(setmetatable({}, OpenGLUtil))
end


function OpenGLUtil.getInstance()
        return OpenGLUtil.instance_f
end


function OpenGLUtil:addImage(image)
        return image
end


function OpenGLUtil:clear()
end


function OpenGLUtil:addRunnable(runnable)
end

OpenGLUtil.instance_f = OpenGLUtil.new()

return OpenGLUtil


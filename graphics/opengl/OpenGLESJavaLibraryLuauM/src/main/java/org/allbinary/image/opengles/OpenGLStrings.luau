--!nonstrict
local JR = require(("../../../../allbinary_java"))
local require, math, io, collectgarbage, string = JR.require, JR.math, JR.io, JR.collectgarbage, JR.string
-- Generated Code Do Not Modify
-- package org.allbinary.image.opengles

local OpenGLStrings = {}
JR.loaded["org.allbinary.image.opengles.OpenGLStrings"] = OpenGLStrings

require("java.lang.String")
local java_lazy, java_real = JR.java_lazy, JR.java_real

local String = JR.java_lazy("java.lang.String")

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

-- class table OpenGLStrings is declared before the requires
OpenGLStrings.__index = OpenGLStrings
OpenGLStrings.className = "OpenGLStrings"
OpenGLStrings.javaClassName = "org.allbinary.image.opengles.OpenGLStrings"

function OpenGLStrings:_init_fields()
    self.GL_ERROR_LABEL = "GLError: "
    self.SET = "set(GL10)"
end

function OpenGLStrings._jinit(self)
    OpenGLStrings._init_fields(self)
    return self
end

function OpenGLStrings.new()
    return OpenGLStrings._jinit(setmetatable({}, OpenGLStrings))
end


function OpenGLStrings.getInstance()
        return OpenGLStrings.instance_f
end

OpenGLStrings.instance_f = OpenGLStrings.new()

return OpenGLStrings


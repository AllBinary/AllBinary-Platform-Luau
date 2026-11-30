--!nonstrict
local JR = require(("../../../../allbinary_java"))
local require, math, io, collectgarbage, string = JR.require, JR.math, JR.io, JR.collectgarbage, JR.string
-- Generated Code Do Not Modify
-- package org.allbinary.graphics.opengles

local OpenGLProcessor = {}
JR.loaded["org.allbinary.graphics.opengles.OpenGLProcessor"] = OpenGLProcessor

require("java.lang.String")
local java_lazy, java_real = JR.java_lazy, JR.java_real

local GL10 = java_lazy("javax.microedition.khronos.opengles.GL10")
local LogUtil = java_lazy("org.allbinary.logic.communication.log.LogUtil")
local CommonStrings = java_lazy("org.allbinary.string.CommonStrings")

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

-- class table OpenGLProcessor is declared before the requires
OpenGLProcessor.__index = OpenGLProcessor
OpenGLProcessor.className = "OpenGLProcessor"
OpenGLProcessor.javaClassName = "org.allbinary.graphics.opengles.OpenGLProcessor"

function OpenGLProcessor:_init_fields()
    self.logUtil = LogUtil.getInstance()
    self.commonStrings = CommonStrings.getInstance()
end

function OpenGLProcessor._jinit(self)
    OpenGLProcessor._init_fields(self)
    return self
end

function OpenGLProcessor.new()
    return OpenGLProcessor._jinit(setmetatable({}, OpenGLProcessor))
end


function OpenGLProcessor:process(gl)
end

return OpenGLProcessor


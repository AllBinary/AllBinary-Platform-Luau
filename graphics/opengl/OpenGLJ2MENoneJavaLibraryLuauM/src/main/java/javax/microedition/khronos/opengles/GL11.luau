--!nonstrict
local JR = require(("../../../../allbinary_java"))
local require, math, io, collectgarbage, string = JR.require, JR.math, JR.io, JR.collectgarbage, JR.string
-- Generated Code Do Not Modify
-- package javax.microedition.khronos.opengles

local GL11 = {}
JR.loaded["javax.microedition.khronos.opengles.GL11"] = GL11

require("java.lang.String")
local java_lazy, java_real = JR.java_lazy, JR.java_real

local GL10 = require("javax.microedition.khronos.opengles.GL10")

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

-- Java interface
-- class table GL11 is declared before the requires
GL11.__index = GL11
GL11.className = "GL11"
GL11.javaClassName = "javax.microedition.khronos.opengles.GL11"
setmetatable(GL11, {__index = GL10})
GL11.java_interfaces = function() return {GL10} end

return GL11


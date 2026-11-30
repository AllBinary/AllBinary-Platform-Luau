--!nonstrict
local JR = require(("../../../../allbinary_java"))
local require, math, io, collectgarbage, string = JR.require, JR.math, JR.io, JR.collectgarbage, JR.string
-- Generated Code Do Not Modify
-- package org.allbinary.graphics.form

local CustomDisplayable = {}
JR.loaded["org.allbinary.graphics.form.CustomDisplayable"] = CustomDisplayable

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

-- class table CustomDisplayable is declared before the requires
CustomDisplayable.__index = CustomDisplayable
CustomDisplayable.className = "CustomDisplayable"
CustomDisplayable.javaClassName = "org.allbinary.graphics.form.CustomDisplayable"

function CustomDisplayable._jinit(self)
    return self
end

function CustomDisplayable.new()
    return CustomDisplayable._jinit(setmetatable({}, CustomDisplayable))
end


function CustomDisplayable:setTitle(title)
end

return CustomDisplayable


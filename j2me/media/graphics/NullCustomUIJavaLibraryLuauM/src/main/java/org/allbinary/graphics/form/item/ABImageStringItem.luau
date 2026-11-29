--!nonstrict
local JR = require(("../../../../../allbinary_java"))
local require, math, io, collectgarbage, string = JR.require, JR.math, JR.io, JR.collectgarbage, JR.string
-- Generated Code Do Not Modify
-- package org.allbinary.graphics.form.item

local ABImageStringItem = {}
JR.loaded["org.allbinary.graphics.form.item.ABImageStringItem"] = ABImageStringItem

require("java.lang.String")
local java_lazy, java_real = JR.java_lazy, JR.java_real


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

-- class table ABImageStringItem is declared before the requires
ABImageStringItem.__index = ABImageStringItem
ABImageStringItem.className = "ABImageStringItem"
ABImageStringItem.javaClassName = "org.allbinary.graphics.form.item.ABImageStringItem"

function ABImageStringItem._jinit(self)
    return self
end

function ABImageStringItem.new()
    return ABImageStringItem._jinit(setmetatable({}, ABImageStringItem))
end

return ABImageStringItem


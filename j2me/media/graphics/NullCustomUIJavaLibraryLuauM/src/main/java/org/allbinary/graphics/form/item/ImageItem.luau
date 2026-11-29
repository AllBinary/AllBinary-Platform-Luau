--!nonstrict
local JR = require(("../../../../../allbinary_java"))
local require, math, io, collectgarbage, string = JR.require, JR.math, JR.io, JR.collectgarbage, JR.string
-- Generated Code Do Not Modify
-- package org.allbinary.graphics.form.item

local ImageItem = {}
JR.loaded["org.allbinary.graphics.form.item.ImageItem"] = ImageItem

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

-- class table ImageItem is declared before the requires
ImageItem.__index = ImageItem
ImageItem.className = "ImageItem"
ImageItem.javaClassName = "org.allbinary.graphics.form.item.ImageItem"

function ImageItem._jinit(self)
    return self
end

function ImageItem.new()
    return ImageItem._jinit(setmetatable({}, ImageItem))
end

return ImageItem


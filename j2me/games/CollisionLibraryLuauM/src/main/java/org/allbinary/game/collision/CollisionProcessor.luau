--!nonstrict
local JR = require(("../../../../allbinary_java"))
local require, math, io, collectgarbage, string = JR.require, JR.math, JR.io, JR.collectgarbage, JR.string
-- Generated Code Do Not Modify
-- package org.allbinary.game.collision

local CollisionProcessor = {}
JR.loaded["org.allbinary.game.collision.CollisionProcessor"] = CollisionProcessor

require("java.lang.String")
local java_lazy, java_real = JR.java_lazy, JR.java_real

local AllBinaryLayer = java_lazy("org.allbinary.layer.AllBinaryLayer")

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

-- class table CollisionProcessor is declared before the requires
CollisionProcessor.__index = CollisionProcessor
CollisionProcessor.className = "CollisionProcessor"
CollisionProcessor.javaClassName = "org.allbinary.game.collision.CollisionProcessor"

function CollisionProcessor._jinit(self)
    return self
end

function CollisionProcessor.new()
    return CollisionProcessor._jinit(setmetatable({}, CollisionProcessor))
end


function CollisionProcessor:isCollision(myLayer, myLayer2)
        return false
end

return CollisionProcessor


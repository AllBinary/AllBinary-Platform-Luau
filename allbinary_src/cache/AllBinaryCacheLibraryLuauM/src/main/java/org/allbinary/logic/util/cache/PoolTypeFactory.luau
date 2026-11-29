--!nonstrict
local JR = require(("../../../../../allbinary_java"))
local require, math, io, collectgarbage, string = JR.require, JR.math, JR.io, JR.collectgarbage, JR.string
-- Generated Code Do Not Modify
-- package org.allbinary.logic.util.cache

local PoolTypeFactory = {}
JR.loaded["org.allbinary.logic.util.cache.PoolTypeFactory"] = PoolTypeFactory

require("java.lang.String")
local java_lazy, java_real = JR.java_lazy, JR.java_real

local CacheTypeFactory = java_lazy("org.allbinary.logic.util.cache.CacheTypeFactory")
local PoolType = java_lazy("org.allbinary.logic.util.cache.PoolType")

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

-- class table PoolTypeFactory is declared before the requires
PoolTypeFactory.__index = PoolTypeFactory
PoolTypeFactory.className = "PoolTypeFactory"
PoolTypeFactory.javaClassName = "org.allbinary.logic.util.cache.PoolTypeFactory"

function PoolTypeFactory:_init_fields()
    self.VECTOR_POOL = PoolType.new(CacheTypeFactory.getInstance().NO_CACHE)
end

function PoolTypeFactory._jinit(self)
    PoolTypeFactory._init_fields(self)
    return self
end

function PoolTypeFactory.new()
    return PoolTypeFactory._jinit(setmetatable({}, PoolTypeFactory))
end


function PoolTypeFactory.getInstance()
        return PoolTypeFactory.instance_f
end

PoolTypeFactory.instance_f = PoolTypeFactory.new()

return PoolTypeFactory


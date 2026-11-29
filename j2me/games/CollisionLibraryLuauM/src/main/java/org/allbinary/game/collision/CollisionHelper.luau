--!nonstrict
local JR = require(("../../../../allbinary_java"))
local require, math, io, collectgarbage, string = JR.require, JR.math, JR.io, JR.collectgarbage, JR.string
--
-- AllBinary Open License Version 1
-- Copyright (c) 2011 AllBinary
-- 
-- By agreeing to this license you and any business entity you represent are
-- legally bound to the AllBinary Open License Version 1 legal agreement.
-- 
-- You may obtain the AllBinary Open License Version 1 legal agreement from
-- AllBinary or the root directory of AllBinary's AllBinary Platform repository.
-- 
-- Created By: Travis Berthelot
--  
-- Generated Code Do Not Modify
-- package org.allbinary.game.collision

local CollisionHelper = {}
JR.loaded["org.allbinary.game.collision.CollisionHelper"] = CollisionHelper

require("java.lang.String")
local java_lazy, java_real = JR.java_lazy, JR.java_real

local CollidableCompositeLayer = java_lazy("org.allbinary.game.layer.CollidableCompositeLayer")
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

-- class table CollisionHelper is declared before the requires
CollisionHelper.__index = CollisionHelper
CollisionHelper.className = "CollisionHelper"
CollisionHelper.javaClassName = "org.allbinary.game.collision.CollisionHelper"

function CollisionHelper:_init_fields()
    if self.sourceLayerInterface == nil then self.sourceLayerInterface = nil end
end


function CollisionHelper._jinit(self, sourceLayerInterface)
    CollisionHelper._init_fields(self)
        self.sourceLayerInterface = sourceLayerInterface
    return self
end

function CollisionHelper.new(...)
    local self = setmetatable({}, CollisionHelper)
    CollisionHelper._jinit(self, ...)
    return self
end


function CollisionHelper:isCollidable(layerInterface)
        return true
end


function CollisionHelper:getOwnerLayerInterface()
        return self.sourceLayerInterface
end


function CollisionHelper:setOwnerLayerInterface(sourceLayerInterface)
        self.sourceLayerInterface = sourceLayerInterface
end

return CollisionHelper


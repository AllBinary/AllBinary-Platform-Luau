--!nonstrict
local JR = require(("../../../../../allbinary_java"))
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
-- package org.allbinary.game.combat.damage

local DamageableBaseBehavior = {}
JR.loaded["org.allbinary.game.combat.damage.DamageableBaseBehavior"] = DamageableBaseBehavior

require("java.lang.String")
local java_lazy, java_real = JR.java_lazy, JR.java_real

local String = JR.java_lazy("java.lang.String")
local Exception = JR.java_lazy("java.lang.Exception")
local DamageableInterface = require("org.allbinary.game.combat.damage.DamageableInterface")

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

-- class table DamageableBaseBehavior is declared before the requires
DamageableBaseBehavior.__index = DamageableBaseBehavior
DamageableBaseBehavior.className = "DamageableBaseBehavior"
DamageableBaseBehavior.javaClassName = "org.allbinary.game.combat.damage.DamageableBaseBehavior"
DamageableBaseBehavior.java_implements = " DamageableInterface "
DamageableBaseBehavior.java_interfaces = function() return {DamageableInterface} end

function DamageableBaseBehavior._jinit(self)
    return self
end

function DamageableBaseBehavior.new()
    return DamageableBaseBehavior._jinit(setmetatable({}, DamageableBaseBehavior))
end


function DamageableBaseBehavior.getInstance()
        return DamageableBaseBehavior.instance_f
end


function DamageableBaseBehavior:getName()
        return (getmetatable(self).javaClassName or getmetatable(self).className)
end


-- throws Exception
function DamageableBaseBehavior:damage(damage, damageType)
end


-- throws Exception
function DamageableBaseBehavior:getDamage(damageType)
        return 6000
end

DamageableBaseBehavior.instance_f = DamageableBaseBehavior.new()

return DamageableBaseBehavior


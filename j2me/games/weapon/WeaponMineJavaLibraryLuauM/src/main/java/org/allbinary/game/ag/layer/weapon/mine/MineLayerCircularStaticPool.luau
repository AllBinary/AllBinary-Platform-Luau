--!nonstrict
local JR = require(("../../../../../../../allbinary_java"))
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
-- package org.allbinary.game.ag.layer.weapon.mine

local MineLayerCircularStaticPool = {}
JR.loaded["org.allbinary.game.ag.layer.weapon.mine.MineLayerCircularStaticPool"] = MineLayerCircularStaticPool

require("java.lang.String")
local java_lazy, java_real = JR.java_lazy, JR.java_real

local Exception = JR.java_lazy("java.lang.Exception")
local WeaponLayerCircularPool = java_lazy("org.allbinary.game.layer.weapon.WeaponLayerCircularPool")
local ViewPositionFactoryInterface = java_lazy("org.allbinary.view.ViewPositionFactoryInterface")
local MineCountedPickedUpLayerInterfaceFactory = java_lazy("org.allbinary.game.ag.layer.weapon.mine.MineCountedPickedUpLayerInterfaceFactory")
local MineLayerFactory = java_lazy("org.allbinary.game.ag.layer.weapon.mine.MineLayerFactory")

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

-- class table MineLayerCircularStaticPool is declared before the requires
MineLayerCircularStaticPool.__index = MineLayerCircularStaticPool
MineLayerCircularStaticPool.className = "MineLayerCircularStaticPool"
MineLayerCircularStaticPool.javaClassName = "org.allbinary.game.ag.layer.weapon.mine.MineLayerCircularStaticPool"

function MineLayerCircularStaticPool._jinit(self)
    return self
end

function MineLayerCircularStaticPool.new()
    return MineLayerCircularStaticPool._jinit(setmetatable({}, MineLayerCircularStaticPool))
end


-- throws Exception
function MineLayerCircularStaticPool.init(viewPositionFactoryInterface)
        MineCountedPickedUpLayerInterfaceFactory.init()
        MineLayerCircularStaticPool.WEAPON_LAYER_CIRCULAR_STATIC_POOL:initAllBinaryLayerCircularPool(MineLayerFactory.new(viewPositionFactoryInterface), 20)
end


function MineLayerCircularStaticPool.getInstance()
        return MineLayerCircularStaticPool.WEAPON_LAYER_CIRCULAR_STATIC_POOL
end

MineLayerCircularStaticPool.WEAPON_LAYER_CIRCULAR_STATIC_POOL = WeaponLayerCircularPool.new()

return MineLayerCircularStaticPool


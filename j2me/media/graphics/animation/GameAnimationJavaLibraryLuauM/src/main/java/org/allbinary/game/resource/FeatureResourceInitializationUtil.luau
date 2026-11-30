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
-- package org.allbinary.game.resource

local FeatureResourceInitializationUtil = {}
JR.loaded["org.allbinary.game.resource.FeatureResourceInitializationUtil"] = FeatureResourceInitializationUtil

require("java.lang.String")
local java_lazy, java_real = JR.java_lazy, JR.java_real

local Exception = JR.java_lazy("java.lang.Exception")
local FeaturedAnimationInterfaceFactoryInterfaceFactory = java_lazy("org.allbinary.animation.FeaturedAnimationInterfaceFactoryInterfaceFactory")
local LogUtil = java_lazy("org.allbinary.logic.communication.log.LogUtil")
local CommonStrings = java_lazy("org.allbinary.string.CommonStrings")
local FeaturedResourceFactory = java_lazy("org.allbinary.game.resource.FeaturedResourceFactory")
local FeaturedResourceRelativeRelationshipFactory = java_lazy("org.allbinary.game.resource.FeaturedResourceRelativeRelationshipFactory")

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

-- class table FeatureResourceInitializationUtil is declared before the requires
FeatureResourceInitializationUtil.__index = FeatureResourceInitializationUtil
FeatureResourceInitializationUtil.className = "FeatureResourceInitializationUtil"
FeatureResourceInitializationUtil.javaClassName = "org.allbinary.game.resource.FeatureResourceInitializationUtil"

function FeatureResourceInitializationUtil:_init_fields()
    self.logUtil = LogUtil.getInstance()
end

function FeatureResourceInitializationUtil._jinit(self)
    FeatureResourceInitializationUtil._init_fields(self)
    return self
end

function FeatureResourceInitializationUtil.new()
    return FeatureResourceInitializationUtil._jinit(setmetatable({}, FeatureResourceInitializationUtil))
end


function FeatureResourceInitializationUtil.getInstance()
        return FeatureResourceInitializationUtil.instance_f
end


-- throws Exception
function FeatureResourceInitializationUtil:init(level)
        local commonStrings = CommonStrings.getInstance()
        self.logUtil:putF(commonStrings.START, self, commonStrings.INIT)
        local featuredResourceFactory = FeaturedAnimationInterfaceFactoryInterfaceFactory.getInstance()
        featuredResourceFactory:init(level)
        FeaturedResourceRelativeRelationshipFactory.getInstance():init(level)
end

FeatureResourceInitializationUtil.instance_f = FeatureResourceInitializationUtil.new()

return FeatureResourceInitializationUtil


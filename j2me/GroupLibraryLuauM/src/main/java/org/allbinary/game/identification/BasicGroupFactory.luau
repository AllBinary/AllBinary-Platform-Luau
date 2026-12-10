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
-- package org.allbinary.game.identification

local BasicGroupFactory = {}
JR.loaded["org.allbinary.game.identification.BasicGroupFactory"] = BasicGroupFactory

require("java.lang.String")
local java_lazy, java_real = JR.java_lazy, JR.java_real

local String = JR.java_lazy("java.lang.String")
local NullUtil = java_lazy("org.allbinary.logic.NullUtil")
local Group = java_lazy("org.allbinary.game.identification.Group")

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

-- class table BasicGroupFactory is declared before the requires
BasicGroupFactory.__index = BasicGroupFactory
BasicGroupFactory.className = "BasicGroupFactory"
BasicGroupFactory.javaClassName = "org.allbinary.game.identification.BasicGroupFactory"

function BasicGroupFactory:_init_fields()
    self.NAME = "GROUP_NAME"
    self.NO_SUCH_GROUP = "No Such Group: "
    self.GOOD = Group.new("Good Guys", (JR.band(java_int(0) + 0x8000, 0xFFFF) - 0x8000))
    self.ENEMY = Group.new("Bad Guys", (JR.band(java_int(1) + 0x8000, 0xFFFF) - 0x8000))
    self.ENEMY_ON_LEVEL = Group.new("Bad Guys on Level", (JR.band(java_int(2) + 0x8000, 0xFFFF) - 0x8000))
    self.NONE = Group.new("Not On A Team", (JR.band(java_int(3) + 0x8000, 0xFFFF) - 0x8000))
    self.GOOD_ARRAY = {self.GOOD}
    self.ENEMY_ARRAY = {self.ENEMY}
    self.ENEMY_ON_LEVEL_ARRAY = {self.ENEMY, self.ENEMY_ON_LEVEL}
    self.NONE_ARRAY = {self.NONE}
end

function BasicGroupFactory._jinit(self)
    BasicGroupFactory._init_fields(self)
    return self
end

function BasicGroupFactory.new()
    return BasicGroupFactory._jinit(setmetatable({}, BasicGroupFactory))
end


function BasicGroupFactory.getInstance()
        if BasicGroupFactory.instance_f == NullUtil.getInstance().NULL_OBJECT then
            BasicGroupFactory.instance_f = BasicGroupFactory.new()
        end
        return BasicGroupFactory.instance_f
end

BasicGroupFactory.instance_f = NullUtil.getInstance().NULL_OBJECT

return BasicGroupFactory


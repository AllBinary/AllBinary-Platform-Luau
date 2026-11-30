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
-- package org.allbinary.game.layer.identification

local GroupItemArrayFactoryInterface = {}
JR.loaded["org.allbinary.game.layer.identification.GroupItemArrayFactoryInterface"] = GroupItemArrayFactoryInterface

require("java.lang.String")
local java_lazy, java_real = JR.java_lazy, JR.java_real

local Exception = JR.java_lazy("java.lang.Exception")
local Group = java_lazy("org.allbinary.game.identification.Group")
local ABCustomItem = java_lazy("org.allbinary.graphics.form.item.ABCustomItem")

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

-- Java interface
-- class table GroupItemArrayFactoryInterface is declared before the requires
GroupItemArrayFactoryInterface.__index = GroupItemArrayFactoryInterface
GroupItemArrayFactoryInterface.className = "GroupItemArrayFactoryInterface"
GroupItemArrayFactoryInterface.javaClassName = "org.allbinary.game.layer.identification.GroupItemArrayFactoryInterface"


-- throws Exception
function GroupItemArrayFactoryInterface:getInstance(groupInterface)
    error("abstract method getInstance")
end

return GroupItemArrayFactoryInterface


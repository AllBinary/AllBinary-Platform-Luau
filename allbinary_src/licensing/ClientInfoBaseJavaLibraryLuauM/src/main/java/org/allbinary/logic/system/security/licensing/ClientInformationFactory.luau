--!nonstrict
local JR = require(("../../../../../../allbinary_java"))
local require, math, io, collectgarbage, string = JR.require, JR.math, JR.io, JR.collectgarbage, JR.string
-- 
-- AllBinary Open License Version 1 
-- Copyright (c) 2022 AllBinary 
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
-- package org.allbinary.logic.system.security.licensing

local ClientInformationFactory = {}
JR.loaded["org.allbinary.logic.system.security.licensing.ClientInformationFactory"] = ClientInformationFactory

require("java.lang.String")
local java_lazy, java_real = JR.java_lazy, JR.java_real

local LogUtil = java_lazy("org.allbinary.logic.communication.log.LogUtil")
local StringUtil = java_lazy("org.allbinary.logic.string.StringUtil")
local CommonStrings = java_lazy("org.allbinary.string.CommonStrings")
local ClientInformation = java_lazy("org.allbinary.logic.system.security.licensing.ClientInformation")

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

-- class table ClientInformationFactory is declared before the requires
ClientInformationFactory.__index = ClientInformationFactory
ClientInformationFactory.className = "ClientInformationFactory"
ClientInformationFactory.javaClassName = "org.allbinary.logic.system.security.licensing.ClientInformationFactory"

function ClientInformationFactory._jinit(self)
    return self
end

function ClientInformationFactory.new()
    return ClientInformationFactory._jinit(setmetatable({}, ClientInformationFactory))
end


function ClientInformationFactory:getInstance()
        local logUtil = LogUtil.getInstance()
        local commonStrings = CommonStrings.getInstance()
        logUtil:putF(commonStrings.NOT_IMPLEMENTED, self, commonStrings.GET_INSTANCE)
        local stringUtil = StringUtil.getInstance()
        return ClientInformation.new(stringUtil.NULL_STRING, stringUtil.NULL_STRING, stringUtil.NULL_STRING, stringUtil.NULL_STRING)
end

return ClientInformationFactory


--!nonstrict
local JR = require(("../../../../../allbinary_java"))
local require, math, io, collectgarbage, string = JR.require, JR.math, JR.io, JR.collectgarbage, JR.string
-- 
-- To change this license header, choose License Headers in Project Properties. 
-- To change this template file, choose Tools | Templates 
-- and open the template in the editor.  
-- Generated Code Do Not Modify
-- package org.allbinary.game.multiplayer.layer

local RemoteInfo = {}
JR.loaded["org.allbinary.game.multiplayer.layer.RemoteInfo"] = RemoteInfo

require("java.lang.String")
local java_lazy, java_real = JR.java_lazy, JR.java_real

local String = JR.java_lazy("java.lang.String")
local StringUtil = java_lazy("org.allbinary.logic.string.StringUtil")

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

-- class table RemoteInfo is declared before the requires
RemoteInfo.__index = RemoteInfo
RemoteInfo.className = "RemoteInfo"
RemoteInfo.javaClassName = "org.allbinary.game.multiplayer.layer.RemoteInfo"


function RemoteInfo._jinit(self, username, actorSessionId, playerInputId, id)
    return self
end

function RemoteInfo.new(...)
    local self = setmetatable({}, RemoteInfo)
    RemoteInfo._jinit(self, ...)
    return self
end

RemoteInfo.NEW_PLAYER_ID = 0
RemoteInfo.REMOTE_INFO = RemoteInfo.new(StringUtil.getInstance().EMPTY_STRING, -1, -1, RemoteInfo.NEW_PLAYER_ID)

return RemoteInfo


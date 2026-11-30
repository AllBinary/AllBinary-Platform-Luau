--!nonstrict
local JR = require(("../../../allbinary_java"))
local require, math, io, collectgarbage, string = JR.require, JR.math, JR.io, JR.collectgarbage, JR.string
-- Generated Code Do Not Modify
-- package org.allbinary.thread

local ThreadObjectUtil = {}
JR.loaded["org.allbinary.thread.ThreadObjectUtil"] = ThreadObjectUtil

require("java.lang.String")
local java_lazy, java_real = JR.java_lazy, JR.java_real

local Runnable = JR.java_lazy("java.lang.Runnable")
local Thread = JR.java_lazy("java.lang.Thread")
local Exception = JR.java_lazy("java.lang.Exception")
local TsUtil = java_lazy("org.allbinary.TsUtil")
local NullPriorityRunnable = java_lazy("org.allbinary.thread.NullPriorityRunnable")
local PriorityRunnable = java_lazy("org.allbinary.thread.PriorityRunnable")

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

-- class table ThreadObjectUtil is declared before the requires
ThreadObjectUtil.__index = ThreadObjectUtil
ThreadObjectUtil.className = "ThreadObjectUtil"
ThreadObjectUtil.javaClassName = "org.allbinary.thread.ThreadObjectUtil"

function ThreadObjectUtil:_init_fields()
    self.NULL_PRIORITY_RUNNABLE = NullPriorityRunnable.new()
end

function ThreadObjectUtil._jinit(self)
    ThreadObjectUtil._init_fields(self)
    return self
end

function ThreadObjectUtil.new()
    return ThreadObjectUtil._jinit(setmetatable({}, ThreadObjectUtil))
end


function ThreadObjectUtil.getInstance()
        return ThreadObjectUtil.instance_f
end


function ThreadObjectUtil:notifyObject(anyType)
        require("java.lang.Thread").signal(anyType)
end


-- throws Exception
function ThreadObjectUtil:waitObject(anyType)
        require("java.lang.Thread").waitOn(anyType)
end


-- throws Exception
function ThreadObjectUtil:waitObjectFor(anyType, delay)
        TsUtil.getInstance():waitFor(anyType, delay)
end


function ThreadObjectUtil:processThread(runnable)
        local thread = require("java.lang.Thread").new(runnable)
        thread:start()
end

ThreadObjectUtil.instance_f = ThreadObjectUtil.new()

return ThreadObjectUtil


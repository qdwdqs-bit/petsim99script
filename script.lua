local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")

local Client = ReplicatedStorage:WaitForChild("Library"):WaitForChild("Client")

local MachineScreens = require(Client:WaitForChild("MachineScreens"))
local TabController = require(Client:WaitForChild("TabController"))

local mailbox = MachineScreens.Get("MailboxMachine", 15)

if not mailbox then
    warn("[Mailbox] Écran introuvable")
    return
end

local success, result = pcall(function()
    return TabController.OpenTab("MailboxMachine")
end)

if not success then
    warn("[Mailbox] Erreur : " .. tostring(result))
else
    print("[Mailbox] Demande d'ouverture envoyée")
end

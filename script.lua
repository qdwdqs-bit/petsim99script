local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")

local Library = ReplicatedStorage:WaitForChild("Library")
local Client = Library:WaitForChild("Client")

local MachineScreens = require(Client:WaitForChild("MachineScreens"))
local TabController = require(Client:WaitForChild("TabController"))

local playerGui = Players.LocalPlayer:WaitForChild("PlayerGui")

-- Attendre que l'écran Mailbox soit disponible
local mailbox = MachineScreens.Get("MailboxMachine", 15)

if not mailbox then
    warn("[Mailbox] Écran introuvable.")
    return
end

-- Demander l'ouverture de la Mailbox
local opened = TabController.OpenTab("MailboxMachine")

if not opened then
    warn("[Mailbox] Impossible d'ouvrir l'interface.")
    return
end

-- Vérifier que l'interface est chargée
local Mailbox = require(Client:WaitForChild("Mailbox"))

-- Afficher la Mailbox
game:GetService("ReplicatedStorage").Library
    .Client.Network

print("[Mailbox] Ouverture demandée.")

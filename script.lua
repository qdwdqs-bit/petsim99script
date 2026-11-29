-- 1. Initialiser les modules
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Client = ReplicatedStorage.Library.Client

local MachineScreens = require(Client.MachineScreens)
local TabController = require(Client.TabController)
local Signal = require(ReplicatedStorage.Library.Signal)

-- 2. Attendre l'écran
local mailbox = MachineScreens.Get("MailboxMachine", 15)

if not mailbox then
    warn("Mailbox introuvable")
    return
end

-- 3. Demander l'ouverture
local opened = TabController.OpenTab("MailboxMachine")

if not opened then
    warn("Impossible d'ouvrir la Mailbox")
    return
end

-- 4. Sélectionner Send après l'initialisation
task.wait(1)
Signal.Fire("Mailbox: Show", "Send")

print("[Mailbox] Ouverte sur Send")

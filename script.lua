local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Client = ReplicatedStorage.Library.Client

local MachineScreens = require(Client.MachineScreens)
local TabController = require(Client.TabController)
local Signal = require(ReplicatedStorage.Library.Signal)

local mailbox = MachineScreens.Get("MailboxMachine", 15)

if not mailbox then
    warn("Mailbox introuvable")
    return
end

TabController.OpenTab("MailboxMachine")

task.wait(1)

Signal.Fire("Mailbox: Show", "Send")

task.wait(0.5)

if mailbox.Frame then
    mailbox.Frame.Visible = false
end

print("[Mailbox] Onglet Send sélectionné et interface masquée.")

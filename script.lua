local success, result = pcall(function()
    local ReplicatedStorage = game:GetService("ReplicatedStorage")
    local Library = ReplicatedStorage:WaitForChild("Library")

    local GUI = require(Library.Client.GUI)
    local MachineScreens = require(Library.Client.MachineScreens)

    print("[Mailbox] Modules détectés.")

    local mailbox = GUI.MailboxMachine()

    if mailbox and mailbox.Frame then
        mailbox.Frame.Visible = true

        local sendFrame = mailbox.Frame:FindFirstChild("SendFrame")

        if sendFrame then
            sendFrame.Visible = true
            print("[Mailbox] Onglet Send trouvé.")
        else
            warn("[Mailbox] SendFrame introuvable.")
        end
    end
end)

if not success then
    warn("[Mailbox] Erreur : " .. tostring(result))
end

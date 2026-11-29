local path = game:GetService("CorePackages")
    .Workspace.Packages._Workspace.BuildExperience.BuildExperience.Components

print("Library :", path:FindFirstChild("Library"))
print("Mailbox :", path:FindFirstChild("Library")
    and path.Library:FindFirstChild("Mailbox"))

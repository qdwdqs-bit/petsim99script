local library = game:GetService("CorePackages")
    .Workspace.Packages._Workspace.BuildExperience
    .BuildExperience.Components.Library

print("=== CONTENU DE LIBRARY ===")

for _, obj in ipairs(library:GetChildren()) do
    print(obj.Name, obj.ClassName)
end

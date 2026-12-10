$directories = @(
    "terraform\environments\dev",
    "terraform\modules",
    "ansible\inventory",
    "ansible\group_vars",
    "ansible\roles",
    "ansible\playbooks",
    "wlst",
    "jenkins",
    "scripts",
    "documentation"
)

foreach ($directory in $directories) {
    New-Item -Path $directory -ItemType Directory -Force | Out-Null
    Write-Host "Created: $directory" -ForegroundColor Green
}

Write-Host "Project structure created successfully!" -ForegroundColor Cyan

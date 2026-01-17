# PowerShell helper to render PlantUML to PNG
# Usage: .\generate_uml.ps1 -puml .\net_micode_notes_packages.puml -out .\net_micode_notes_packages.png
param(
    [string]$puml = ".\net_micode_notes_packages.puml",
    [string]$out = ".\net_micode_notes_packages.png",
    [string]$plantumlJar = "plantuml.jar"
)

# Check if plantuml.jar exists
if (-not (Test-Path $plantumlJar)) {
    Write-Host "plantuml.jar not found. Please download PlantUML jar and place it as $plantumlJar in this folder." -ForegroundColor Yellow
    Write-Host "Or install PlantUML and Graphviz, then run: java -jar plantuml.jar -tpng -o . $puml"
    exit 1
}

# Ensure Java is available
try {
    java -version > $null 2>&1
} catch {
    Write-Host "Java not found in PATH. Please install Java (JRE) to run PlantUML." -ForegroundColor Red
    exit 1
}

# Render to PNG
java -jar $plantumlJar -tpng -o . $puml
if ($LASTEXITCODE -eq 0) {
    Write-Host "Rendered PNG successfully. Output is placed next to the puml file." -ForegroundColor Green
} else {
    Write-Host "PlantUML rendering failed. Exit code: $LASTEXITCODE" -ForegroundColor Red
}

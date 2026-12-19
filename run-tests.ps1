# Report directory
$reportDirectory = Join-Path $PSScriptRoot "newman"

# Create directory if it doesn't exist
if (!(Test-Path $reportDirectory)) {
    New-Item -Path $reportDirectory -ItemType Directory | Out-Null
}

# Get existing report numbers
$existingNumbers = @(
    Get-ChildItem -Path $reportDirectory -Filter "Report-*.html" |
    ForEach-Object {
        if ($_.BaseName -match '^Report-(\d+)$') {
            [int]$Matches[1]
        }
    }
)

# Calculate next report number
$nextNumber = 1

if ($existingNumbers.Count -gt 0) {
    $nextNumber = ($existingNumbers | Measure-Object -Maximum).Maximum + 1
}

# Generate report filename
$reportNumber = $nextNumber.ToString().PadLeft(3, '0')
$reportName = "Report-$reportNumber.html"
$reportPath = Join-Path $reportDirectory $reportName

# Run Newman
newman run (Join-Path $PSScriptRoot "Restful-Booker-Collection.json") `
    -e (Join-Path $PSScriptRoot "Restful-Booker-Environment.json") `
    -d (Join-Path $PSScriptRoot "Test Data\booking-test-data.csv") `
    --reporters="cli,htmlextra" `
    "--reporter-htmlextra-export=$reportPath"   
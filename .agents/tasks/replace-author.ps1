# Replacement script for author references
$repoPath = "d:\Research-as-code\Research_as_a_Code"
Set-Location $repoPath

# Binary file extensions to skip
$binaryExtensions = @('.png', '.jpg', '.jpeg', '.gif', '.svg', '.ico', '.webp', '.pdf', '.zip', '.tar', '.gz', '.whl', '.pyc', '.bin', '.exe', '.dll', '.so', '.dylib', '.pptx', '.docx', '.xlsx', '.xls', '.ppt', '.7z', '.rar', '.iso', '.apk', '.dmg', '.rpm', '.deb', '.wav', '.mp3', '.mp4', '.avi', '.mkv', '.mov', '.flac', '.aac', '.odb', '.odf', '.odg', '.odp', '.ods', '.odt', '.sxc', '.sxd', '.sxi', '.sxi', '.jar', '.class', '.war', '.ear', '.so', '.dylib', '.a', '.lib', '.pdb', '.pdb', '.dbg', '.map', '.o', '.obj')

# Get all tracked files
$trackedFiles = git ls-files

$totalFiles = $trackedFiles.Count
$modifiedFiles = @()
$skippedFiles = 0
$processed = 0

Write-Host "Processing $totalFiles files..."

foreach ($file in $trackedFiles) {
    $processed++
    if ($processed % 500 -eq 0) {
        Write-Host "Processed $processed / $totalFiles files... Modified: $($modifiedFiles.Count)"
    }
    
    # Skip the report file itself and tracked_files.txt and this script
    if ($file -eq ".agents/tasks/replacement-report.md" -or $file -eq ".agents/tasks/tracked_files.txt" -or $file -eq ".agents/tasks/replace-author.ps1") {
        $skippedFiles++
        continue
    }
    
    # Check if binary
    $ext = [System.IO.Path]::GetExtension($file).ToLower()
    if ($binaryExtensions -contains $ext) {
        $skippedFiles++
        continue
    }
    
    $fullPath = Join-Path -Path $repoPath -ChildPath $file
    if (-not (Test-Path $fullPath)) {
        $skippedFiles++
        continue
    }
    
    try {
        $content = Get-Content $fullPath -Raw -Encoding UTF8 -ErrorAction Stop
        
        $original = $content
        $content = $content -replace "MrCsabaToth", "Ayush-Singh986"
        $content = $content -replace "Csaba Toth", "Ayush-Singh986"
        $content = $content -replace "csabatoth", "ayush-singh986"
        $content = $content -replace "CsabaToth", "Ayush-Singh986"
        
        if ($content -ne $original) {
            Set-Content $fullPath -Value $content -Encoding UTF8 -NoNewline -ErrorAction Stop
            $modifiedFiles += $file
        }
    }
    catch {
        # Skip files that can't be read (e.g., encoding issues, locked files)
        $skippedFiles++
        Write-Host "Skipped: $file - $($_.Exception.Message)" -ForegroundColor Yellow
    }
}

Write-Host ""
Write-Host "=== Summary ==="
Write-Host "Total files scanned: $totalFiles"
Write-Host "Modified files: $($modifiedFiles.Count)"
Write-Host "Skipped files (binary/other): $skippedFiles"

# Save modified files list
$modifiedFiles | Set-Content ".agents/tasks/modified_files.txt"

Write-Host "Modified files list saved to .agents/tasks/modified_files.txt"

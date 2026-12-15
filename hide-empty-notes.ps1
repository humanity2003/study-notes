# Run from the my-study-notes folder:  powershell -ExecutionPolicy Bypass -File .\hide-empty-notes.ps1
# Adds "draft: true" to every EMPTY note in content\, so blank pages aren't published.
# Notes with any content are not touched.
$count = 0
Get-ChildItem -Path .\content -Recurse -Filter *.md |
  Where-Object { $_.Length -eq 0 } |
  ForEach-Object {
    Set-Content -Path $_.FullName -Value "---`ndraft: true   # remove when this note is ready to publish`n---" -Encoding UTF8
    $count++
  }
Write-Host "Marked $count empty notes as drafts."

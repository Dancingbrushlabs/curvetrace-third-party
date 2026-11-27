param(
    [Parameter(Mandatory=$true)][string]$Bundle,
    [Parameter(Mandatory=$true)][string]$Destination,
    [string]$LibraryOverlay = ''
)
$ErrorActionPreference = 'Stop'
# Publisher permission: recipients may use, copy and modify this helper to
# exercise open-source library modification/replacement rights. This permission
# imposes no further restriction on rights granted by the component licenses.
# Create a separate user-writable copy. Never edit WindowsApps, a signing key,
# trust settings, or an installed application's files.
$source = (Resolve-Path -LiteralPath $Bundle).Path
$target = [IO.Path]::GetFullPath($Destination)
if (Test-Path -LiteralPath $target) { throw 'Destination must not already exist.' }
if ($target.StartsWith($source + '\', [StringComparison]::OrdinalIgnoreCase)) {
    throw 'Destination must not be inside the source bundle.'
}
foreach ($relative in @('CurveTrace.exe', '_internal\PySide6\Qt6Core.dll')) {
    if (!(Test-Path -LiteralPath (Join-Path $source $relative))) { throw "Not a compatible Windows onedir payload: $relative" }
}
if ($LibraryOverlay) {
    $overlay = (Resolve-Path -LiteralPath $LibraryOverlay).Path
    # Overlay has _internal/PySide6 and/or _internal/shiboken6, matching the payload.
    $changes = @(Get-ChildItem -LiteralPath $overlay -Recurse -File)
    if (!$changes.Count) { throw 'Overlay is empty.' }
    foreach ($file in $changes) {
        $rel = $file.FullName.Substring($overlay.Length + 1)
        if ($rel -notmatch '^_internal\\(PySide6|shiboken6)\\' -or
            $file.Extension -notin @('.dll', '.pyd') -or
            $rel -match 'virtualkeyboard|ffmpeg|avcodec|avformat|avutil|Qt6Charts|Qt6Graphs|Qt6DataVisualization') {
            throw "Unexpected overlay file: $rel"
        }
    }
}
New-Item -ItemType Directory -Path $target | Out-Null
# An installed payload also contains package metadata; it is not needed to run
# the copied desktop EXE. Keep only the application and its internal dependencies.
Copy-Item -LiteralPath (Join-Path $source 'CurveTrace.exe') -Destination $target
Copy-Item -LiteralPath (Join-Path $source '_internal') -Destination $target -Recurse
$record = @()
if ($LibraryOverlay) {
    foreach ($file in $changes) {
        $rel = $file.FullName.Substring($overlay.Length + 1)
        $dest = Join-Path $target $rel
        New-Item -ItemType Directory -Path (Split-Path $dest) -Force | Out-Null
        Copy-Item -LiteralPath $file.FullName -Destination $dest
        $record += [ordered]@{file=$rel; sha256=(Get-FileHash -LiteralPath $dest -Algorithm SHA256).Hash.ToLowerInvariant()}
    }
}
ConvertTo-Json -InputObject @($record) -Depth 3 | Set-Content -LiteralPath (Join-Path $target 'library-overlay.json') -Encoding utf8
Write-Output "Created separate runnable workspace: $target"
Write-Output 'Run CurveTrace.exe from that folder. No publisher signing key or administrator rights are needed.'
Write-Output 'Only use ABI-compatible x64 libraries. A successful copy is not proof that a modified library works.'

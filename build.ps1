$ErrorActionPreference = 'Stop'
$pkg = Get-Content "$PSScriptRoot/package/package.json" -Raw | ConvertFrom-Json
$id = $pkg.name
$v = $pkg.version
$base = 'https://github.com/gcnwm/AvatarPoseLibrary/releases'
$out = "$PSScriptRoot/dist"
New-Item -ItemType Directory -Force $out | Out-Null
$file = "$id-$v.zip"
$zip = "$out/$file"
if (Test-Path $zip) { Remove-Item -LiteralPath $zip }
[IO.Compression.ZipFile]::CreateFromDirectory("$PSScriptRoot/package", $zip)
$archive = [IO.Compression.ZipFile]::OpenRead($zip)
try {
    if (!$archive.GetEntry('package.json') -or !$archive.GetEntry('Editor/FolderImport.cs')) {
        throw 'Invalid package layout'
    }
} finally { $archive.Dispose() }
$pkg | Add-Member url "$base/download/v$v/$file"
$pkg | Add-Member zipSHA256 (Get-FileHash $zip).Hash.ToLowerInvariant()
$versions = @{ $v = $pkg }
$previous = Get-Content "$PSScriptRoot/versions.json" -Raw | ConvertFrom-Json -AsHashtable
foreach ($version in $previous.Keys) {
    if ($version -eq $v) { throw "Version $v already released" }
    $versions[$version] = $previous[$version]
}
[ordered]@{
    name = 'gcnwm AvatarPoseLibrary Extensions'
    id = 'com.gcnwm.apl-repo'
    url = "$base/latest/download/index.json"
    packages = @{ $id = @{ versions = $versions } }
} | ConvertTo-Json -Depth 10 | Set-Content "$out/index.json" -Encoding utf8NoBOM
Get-FileHash $zip

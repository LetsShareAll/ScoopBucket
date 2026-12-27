param(
    [string]$BucketPath = '../bucket',
    [string]$OutputPath = '../AppList.md',
    [int]$UtcOffsetHours = -8
)

try {
    $executionPath = Get-Location
    Set-Location $PSScriptRoot

    $bucketName = 'lssa'
    $bucketUrl = 'https://github.com/LetsShareAll/ScoopBucket.git'
    $manifestBaseUrl = 'https://github.com/LetsShareAll/ScoopBucket/blob/main/bucket'
    $commitBaseUrl = 'https://github.com/LetsShareAll/ScoopBucket/commit'

    # Keep this script ASCII-only: Windows PowerShell 5.1 may misparse UTF-8 files without a BOM.
    # Chinese output strings are stored as \uXXXX escapes and decoded at runtime.
    function ConvertFrom-UnicodeEscape([string]$Text) {
        return [regex]::Unescape($Text)
    }

    $utcOffsetLabel = if ($UtcOffsetHours -ge 0) { "+$UtcOffsetHours" } else { "$UtcOffsetHours" }

    $text = @{
        PageTitle = ConvertFrom-UnicodeEscape('# \u5e94\u7528\u5217\u8868')
        TipCopy = ConvertFrom-UnicodeEscape('> \u6bcf\u4e2a\u4ee3\u7801\u5757\u53f3\u4e0a\u89d2\u90fd\u6709\u590d\u5236\u6309\u94ae\uff0c\u53ef\u6309\u9700\u5206\u522b\u590d\u5236\u4e0b\u9762\u7684\u547d\u4ee4\u3002')
        TipCommands = ConvertFrom-UnicodeEscape('\u6bcf\u4e2a\u5e94\u7528\u63d0\u4f9b\u4e09\u6761\u72ec\u7acb\u547d\u4ee4\uff1a\u6dfb\u52a0 Bucket\u3001Scoop \u5b89\u88c5\u548c\u5168\u5c40\u5b89\u88c5\u3002')
        IndexTitle = ConvertFrom-UnicodeEscape('## \u5e94\u7528\u7d22\u5f15')
        Unknown = ConvertFrom-UnicodeEscape('\u672a\u77e5')
        NoDescription = ConvertFrom-UnicodeEscape('\u6682\u65e0\u63cf\u8ff0')
        VersionLabel = ConvertFrom-UnicodeEscape('- **\u7248\u672c\u4fe1\u606f\uff1a**')
        DescriptionLabel = ConvertFrom-UnicodeEscape('- **\u5e94\u7528\u7b80\u4ecb\uff1a**')
        LicenseLabel = ConvertFrom-UnicodeEscape('- **\u8bb8\u53ef\u534f\u8bae\uff1a**')
        HomepageLabel = ConvertFrom-UnicodeEscape('- **\u9879\u76ee\u4e3b\u9875\uff1a**')
        ManifestLabel = ConvertFrom-UnicodeEscape('- **\u6e05\u5355\uff1a**')
        UpdatedLabel = ConvertFrom-UnicodeEscape("- **\u66f4\u65b0\u65f6\u95f4\uff08UTC$UtcOffsetLabel\uff09\uff1a**")
        NotesLabel = ConvertFrom-UnicodeEscape('- **\u6ce8\u610f\u4e8b\u9879\uff1a**')
        CommandHeading = ConvertFrom-UnicodeEscape('- **\u5b89\u88c5\u547d\u4ee4\uff1a**')
        CommandAddBucket = ConvertFrom-UnicodeEscape('  1. \u6dfb\u52a0\u0020\u0042\u0075\u0063\u006b\u0065\u0074\uff1a')
        CommandInstall = ConvertFrom-UnicodeEscape('  2. \u5b89\u88c5\u8f6f\u4ef6\uff08\u4e8c\u9009\u4e00\uff09\uff1a')
        CommandUserInstall = ConvertFrom-UnicodeEscape('     - \u7528\u6237\u5b89\u88c5\uff1a')
        CommandGlobalInstall = ConvertFrom-UnicodeEscape('     - \u5168\u5c40\u5b89\u88c5\uff1a')
        StatusLabel = ConvertFrom-UnicodeEscape('- **\u89e3\u6790\u72b6\u6001\uff1a**')
        ParseFailed = ConvertFrom-UnicodeEscape('\u6e05\u5355\u89e3\u6790\u5931\u8d25')
    }

    # Build a slug that matches the anchor GitHub generates for the app heading
    function Get-AppAnchor([string]$AppName) {
        $slug = $AppName.Trim().ToLowerInvariant()
        $slug = $slug -replace '[^\p{L}\p{N}\s_-]', ''
        $slug = $slug -replace '\s+', '-'
        return $slug
    }

    # Use the last git commit that touched each manifest (committer date and
    # hash), converted to the configured fixed UTC offset. Checkout timestamps
    # are not stable and do not represent when a package was actually updated.
    function Get-ManifestUpdatedInfo([string]$ManifestPath) {
        $gitCommand = Get-Command git -ErrorAction SilentlyContinue
        if (-not $gitCommand) { return $null }

        $fullManifestPath = [System.IO.Path]::GetFullPath($ManifestPath)
        $repoRoot = [System.IO.Path]::GetFullPath((Join-Path $PSScriptRoot '..'))
        $rootPrefix = $repoRoot.TrimEnd('\', '/') + [System.IO.Path]::DirectorySeparatorChar
        if (-not $fullManifestPath.StartsWith($rootPrefix, [System.StringComparison]::OrdinalIgnoreCase)) {
            return $null
        }
        $relativePath = $fullManifestPath.Substring($rootPrefix.Length).Replace('\', '/')

        try {
            $gitOutput = & $gitCommand.Source -C $repoRoot log -1 --format=%H%x20%cI -- $relativePath 2>$null
            if ($LASTEXITCODE -ne 0) { return $null }
            if (-not $gitOutput) { return $null }
            $gitOutput = ($gitOutput | Select-Object -First 1).ToString().Trim()
            if (-not $gitOutput) { return $null }
            $parts = $gitOutput -split '\s+', 2
            if ($parts.Count -lt 2) { return $null }
            $commitHash = $parts[0]
            $commitIso = $parts[1]

            $commitTime = [DateTimeOffset]::Parse($commitIso, [System.Globalization.CultureInfo]::InvariantCulture)
            $offset = [TimeSpan]::FromHours($UtcOffsetHours)
            return [pscustomobject]@{
                Date = $commitTime.ToOffset($offset).ToString('yyyy-MM-dd', [System.Globalization.CultureInfo]::InvariantCulture)
                CommitHash = $commitHash
            }
        }
        catch {
            return $null
        }
    }

    # Sort by manifest file name so every generated list has the same order
    $manifestFiles = Get-ChildItem -Path $BucketPath -Filter '*.json' | Sort-Object { $_.BaseName.ToLowerInvariant() }
    $indexLines = @()
    $sectionLines = @()

    foreach ($file in $manifestFiles) {
        $packageName = $file.BaseName
        $manifestMarkdown = "[$packageName.json]($manifestBaseUrl/$packageName.json)"

        try {
            $content = Get-Content $file.FullName -Raw -Encoding UTF8
            $manifest = $content | ConvertFrom-Json

            $name = $manifest.name
            if (-not $name) { $name = $packageName }

            $version = $manifest.version
            if (-not $version) { $version = $text.Unknown }

            $description = $manifest.description
            if (-not $description) { $description = $text.NoDescription }

            $license = $manifest.license
            if (-not $license) { $license = $text.Unknown }

            $homepage = $manifest.homepage
            if ($homepage) {
                $homepageMarkdown = "<$homepage>"
            }
            else {
                $homepageMarkdown = '-'
            }

            $notes = $manifest.notes

            $updated = Get-ManifestUpdatedInfo $file.FullName
            if ($updated) {
                $updatedMarkdown = "[$($updated.Date)]($commitBaseUrl/$($updated.CommitHash))"
            }
            else {
                $updatedMarkdown = $text.Unknown
            }
            $versionMarkdown = "[$version]($manifestBaseUrl/$packageName.json)"
            $anchor = Get-AppAnchor $name

            $indexLines += "- [$name](#$anchor)"
            $sectionLines += "## $name"
            $sectionLines += ''
            $sectionLines += "$($text.UpdatedLabel) $updatedMarkdown"
            $sectionLines += "$($text.VersionLabel) $versionMarkdown"
            $sectionLines += "$($text.DescriptionLabel) $description"
            $sectionLines += "$($text.HomepageLabel) $homepageMarkdown"
            $sectionLines += "$($text.LicenseLabel) $license"
            if ($notes) {
                $noteItems = if ($notes -is [array]) { $notes } else { @($notes) }
                $noteItems = @($noteItems | Where-Object { $_ -and ([string]$_).Trim() })
                if ($noteItems.Count -gt 0) {
                    $sectionLines += $text.NotesLabel
                    foreach ($note in $noteItems) {
                        $sectionLines += "  - $([string]$note)".TrimEnd()
                    }
                }
            }
            $sectionLines += $text.CommandHeading
            $sectionLines += ''
            $sectionLines += $text.CommandAddBucket
            $sectionLines += ''
            $sectionLines += '     ```powershell'
            $sectionLines += "     scoop bucket add $bucketName $bucketUrl"
            $sectionLines += '     ```'
            $sectionLines += ''
            $sectionLines += $text.CommandInstall
            $sectionLines += ''
            $sectionLines += $text.CommandUserInstall
            $sectionLines += ''
            $sectionLines += '       ```powershell'
            $sectionLines += "       scoop install $bucketName/$packageName"
            $sectionLines += '       ```'
            $sectionLines += ''
            $sectionLines += $text.CommandGlobalInstall
            $sectionLines += ''
            $sectionLines += '       ```powershell'
            $sectionLines += "       sudo scoop install $bucketName/$packageName -g"
            $sectionLines += '       ```'
            $sectionLines += ''
        }
        catch {
            $anchor = Get-AppAnchor $packageName
            $indexLines += "- [$packageName](#$anchor)"
            $sectionLines += "## $packageName"
            $sectionLines += ''
            $sectionLines += "$($text.StatusLabel) $($text.ParseFailed)"
            $sectionLines += "$($text.ManifestLabel) $manifestMarkdown"
            $sectionLines += ''
        }
    }

    $output = @()
    $output += $text.PageTitle
    $output += ''
    $output += '> [!TIP]'
    $output += $text.TipCopy
    $output += ''
    $output += $text.TipCommands
    $output += ''
    $output += $text.IndexTitle
    $output += ''
    $output += $indexLines
    $output += ''
    $output += $sectionLines

    if ($output.Count -gt 1 -and $output[-1] -eq '') {
        $output = $output[0..($output.Count - 2)]
    }

    # Always write UTF-8 without BOM and CRLF line endings
    $markdown = ($output -join "`r`n") + "`r`n"
    $resolvedOutputPath = $ExecutionContext.SessionState.Path.GetUnresolvedProviderPathFromPSPath($OutputPath)
    [System.IO.File]::WriteAllText($resolvedOutputPath, $markdown, [System.Text.UTF8Encoding]::new($false))
    Write-Host "Generation completed: $OutputPath"

    Set-Location $executionPath
}
catch {
    Write-Host "Error: $($_.Exception.Message)"
    exit 1
}

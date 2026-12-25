param(
    [string]$BucketPath = '../bucket',
    [string]$OutputPath = '../AppList.md'
)

try {
    $executionPath = Get-Location
    Set-Location $PSScriptRoot

    $bucketName = 'lssa'
    $bucketUrl = 'https://github.com/LetsShareAll/ScoopBucket.git'

    # 生成与 GitHub Markdown 标题锚点一致的链接标识
    function Get-AppAnchor([string]$AppName) {
        $slug = $AppName.Trim().ToLowerInvariant()
        $slug = $slug -replace '[^\p{L}\p{N}\s_-]', ''
        $slug = $slug -replace '\s+', '-'
        return $slug
    }

    # 按清单文件名排序，保证每次生成的结果顺序一致
    $manifestFiles = Get-ChildItem -Path $BucketPath -Filter '*.json' | Sort-Object { $_.BaseName.ToLowerInvariant() }
    $indexLines = @()
    $sectionLines = @()

    foreach ($file in $manifestFiles) {
        $packageName = $file.BaseName

        try {
            $content = Get-Content $file.FullName -Raw -Encoding UTF8
            $manifest = $content | ConvertFrom-Json

            $name = $manifest.name
            if (-not $name) { $name = $packageName }

            $version = $manifest.version
            if (-not $version) { $version = '未知' }

            $description = $manifest.description
            if (-not $description) { $description = '暂无描述' }

            $license = $manifest.license
            if (-not $license) { $license = '未知' }

            $homepage = $manifest.homepage
            if ($homepage) {
                $homepageMarkdown = "[访问主页]($homepage)"
            }
            else {
                $homepageMarkdown = '-'
            }

            $lastModified = $file.LastWriteTime.ToString('yyyy-MM-dd')
            $anchor = Get-AppAnchor $name

            $indexLines += "- [$name](#$anchor)"
            $sectionLines += "## $name"
            $sectionLines += ''
            $sectionLines += "- **版本：** $version"
            $sectionLines += "- **描述：** $description"
            $sectionLines += "- **许可证：** $license"
            $sectionLines += "- **主页：** $homepageMarkdown"
            $sectionLines += "- **最后更新时间：** $lastModified"
            $sectionLines += ''
            $sectionLines += '**安装命令**'
            $sectionLines += ''
            $sectionLines += '```powershell'
            $sectionLines += "scoop bucket add $bucketName $bucketUrl"
            $sectionLines += '```'
            $sectionLines += ''
            $sectionLines += '```powershell'
            $sectionLines += "scoop install $bucketName/$packageName"
            $sectionLines += '```'
            $sectionLines += ''
            $sectionLines += '```powershell'
            $sectionLines += "sudo scoop install $bucketName/$packageName -g"
            $sectionLines += '```'
            $sectionLines += ''
        }
        catch {
            $anchor = Get-AppAnchor $packageName
            $indexLines += "- [$packageName](#$anchor)"
            $sectionLines += "## $packageName"
            $sectionLines += ''
            $sectionLines += '- **状态：** 清单解析失败'
            $sectionLines += ''
        }
    }

    $output = @()
    $output += '# 应用列表'
    $output += ''
    $output += '> [!TIP]'
    $output += '> 每个代码块右上角都有复制按钮，可按需分别复制下面的命令。'
    $output += ''
    $output += '每个应用提供三条独立命令：添加 Bucket、Scoop 安装和全局安装。'
    $output += ''
    $output += '## 应用索引'
    $output += ''
    $output += $indexLines
    $output += ''
    $output += $sectionLines

    if ($output.Count -gt 1 -and $output[-1] -eq '') {
        $output = $output[0..($output.Count - 2)]
    }

    $output | Out-File -FilePath $OutputPath -Encoding UTF8
    Write-Host "Generation completed: $OutputPath"

    Set-Location $executionPath
}
catch {
    Write-Host "Error: $($_.Exception.Message)"
    exit 1
}

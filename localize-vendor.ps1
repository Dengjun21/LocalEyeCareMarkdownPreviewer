<#
.SYNOPSIS
  Replace known CDN asset URLs in HTML files with local vendor paths.

.DESCRIPTION
  This script is intended for the EyeCare Markdown Previewer offline bundle.
  It scans one HTML file or all HTML files in a folder, rewrites the known
  CDN references to files under the local vendor folder, and removes the
  Google Fonts preconnect links.

  The script is idempotent. Running it again on an already localized file
  produces no changes. A .bak backup is created before the first change.

.PARAMETER Path
  An HTML file or a folder. Defaults to the folder containing this script.

.PARAMETER VendorDir
  The local vendor folder. Defaults to "vendor" next to this script.

.PARAMETER Recurse
  Process HTML files in subfolders too.

.PARAMETER DryRun
  Show what would change without writing any file.

.PARAMETER NoBackup
  Do not create a .bak file before writing.

.EXAMPLE
  .\localize-vendor.ps1 -DryRun

.EXAMPLE
  .\localize-vendor.ps1 -Path ".\eye_care_markdown_previewer (1).html"

.NOTES
  To add a new dependency, add one entry to the $Mappings table below and
  place the corresponding file under vendor. Use {{VENDOR}} in Replacement
  and the script will calculate the correct relative path for each HTML file.
#>

[CmdletBinding()]
param(
    [string]$Path = '',
    [string]$VendorDir = 'vendor',
    [switch]$Recurse,
    [switch]$DryRun,
    [switch]$NoBackup
)

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

$scriptRoot = $PSScriptRoot
if ([string]::IsNullOrWhiteSpace($scriptRoot)) {
    $scriptRoot = Split-Path -Parent $MyInvocation.MyCommand.Path
}
if ([string]::IsNullOrWhiteSpace($scriptRoot)) {
    $scriptRoot = (Get-Location).Path
}
if ([string]::IsNullOrWhiteSpace($Path)) {
    $Path = $scriptRoot
}

$Mappings = @(
    [pscustomobject]@{
        Name        = 'Google Fonts preconnect cleanup'
        Pattern     = '(?m)^[ \t]*<link[^>]*href=["'']https://fonts\.(?:googleapis|gstatic)\.com["''][^>]*>[ \t]*(?:\r?\n)?'
        Replacement = ''
        Required    = $null
    },
    [pscustomobject]@{
        Name        = 'Tailwind CSS'
        Pattern     = 'https://cdn\.tailwindcss\.com(?:/[^"''<>\s]+)?'
        Replacement = '{{VENDOR}}/tailwind.min.js'
        Required    = 'tailwind.min.js'
    },
    [pscustomobject]@{
        Name        = 'Lucide icons'
        Pattern     = 'https://unpkg\.com/lucide@[^"''<>\s]+'
        Replacement = '{{VENDOR}}/lucide.min.js'
        Required    = 'lucide.min.js'
    },
    [pscustomobject]@{
        Name        = 'marked'
        Pattern     = 'https://cdn\.jsdelivr\.net/npm/marked(?:@[^/"''<>\s]+)?/marked\.min\.js'
        Replacement = '{{VENDOR}}/marked.min.js'
        Required    = 'marked.min.js'
    },
    [pscustomobject]@{
        Name        = 'Mermaid'
        Pattern     = 'https://cdn\.jsdelivr\.net/npm/mermaid@[^/"''<>\s]+/dist/mermaid\.min\.js'
        Replacement = '{{VENDOR}}/mermaid.min.js'
        Required    = 'mermaid.min.js'
    },
    [pscustomobject]@{
        Name        = 'Highlight.js dark theme'
        Pattern     = 'https://cdnjs\.cloudflare\.com/ajax/libs/highlight\.js/[^/"''<>\s]+/styles/github-dark\.min\.css'
        Replacement = '{{VENDOR}}/highlight-github-dark.min.css'
        Required    = 'highlight-github-dark.min.css'
    },
    [pscustomobject]@{
        Name        = 'Highlight.js light theme'
        Pattern     = 'https://cdnjs\.cloudflare\.com/ajax/libs/highlight\.js/[^/"''<>\s]+/styles/github\.min\.css'
        Replacement = '{{VENDOR}}/highlight-github.min.css'
        Required    = 'highlight-github.min.css'
    },
    [pscustomobject]@{
        Name        = 'Highlight.js runtime'
        Pattern     = 'https://cdnjs\.cloudflare\.com/ajax/libs/highlight\.js/[^/"''<>\s]+/highlight\.min\.js'
        Replacement = '{{VENDOR}}/highlight.min.js'
        Required    = 'highlight.min.js'
    },
    [pscustomobject]@{
        Name        = 'KaTeX stylesheet'
        Pattern     = 'https://cdn\.jsdelivr\.net/npm/katex@[^/"''<>\s]+/dist/katex\.min\.css'
        Replacement = '{{VENDOR}}/katex.min.css'
        Required    = 'katex.min.css'
    },
    [pscustomobject]@{
        Name        = 'KaTeX runtime'
        Pattern     = 'https://cdn\.jsdelivr\.net/npm/katex@[^/"''<>\s]+/dist/katex\.min\.js'
        Replacement = '{{VENDOR}}/katex.min.js'
        Required    = 'katex.min.js'
    },
    [pscustomobject]@{
        Name        = 'Google Fonts stylesheet'
        Pattern     = 'https://fonts\.googleapis\.com/css2\?[^"''<>\s]+'
        Replacement = '{{VENDOR}}/google-fonts.css'
        Required    = 'google-fonts.css'
    }
)

function Resolve-ExistingPath {
    param([string]$InputPath)

    $resolved = Resolve-Path -LiteralPath $InputPath
    return $resolved.ProviderPath
}

function Get-RelativeVendorPath {
    param(
        [string]$FromDirectory,
        [string]$ToDirectory
    )

    $from = $FromDirectory.TrimEnd('\', '/') + [IO.Path]::DirectorySeparatorChar
    $to = $ToDirectory.TrimEnd('\', '/') + [IO.Path]::DirectorySeparatorChar
    $relative = ([Uri]$from).MakeRelativeUri([Uri]$to).ToString()
    $relative = [Uri]::UnescapeDataString($relative).TrimEnd('/')

    if ([string]::IsNullOrWhiteSpace($relative)) {
        return '.'
    }

    return ($relative -replace '\\', '/')
}

function Get-BackupPath {
    param([string]$FilePath)

    $candidate = $FilePath + '.bak'
    if (-not (Test-Path -LiteralPath $candidate)) {
        return $candidate
    }

    $stamp = Get-Date -Format 'yyyyMMdd-HHmmss'
    return $FilePath + '.' + $stamp + '.bak'
}

$Path = Resolve-ExistingPath -InputPath $Path

$vendorPath = $VendorDir
if (-not [IO.Path]::IsPathRooted($vendorPath)) {
    $vendorPath = Join-Path $scriptRoot $vendorPath
}
$vendorPath = Resolve-ExistingPath -InputPath $vendorPath

$requiredFiles = $Mappings |
    Where-Object { -not [string]::IsNullOrWhiteSpace($_.Required) } |
    ForEach-Object { $_.Required } |
    Sort-Object -Unique

foreach ($required in $requiredFiles) {
    $requiredPath = Join-Path $vendorPath $required
    if (-not (Test-Path -LiteralPath $requiredPath -PathType Leaf)) {
        throw "Missing vendor asset: $requiredPath"
    }
}

$fontDirectory = Join-Path $vendorPath 'fonts'
if (-not (Test-Path -LiteralPath $fontDirectory -PathType Container)) {
    Write-Warning "Font directory not found: $fontDirectory"
}

if (Test-Path -LiteralPath $Path -PathType Leaf) {
    if ($Path -notmatch '\.html?$') {
        throw "Input file is not an HTML file: $Path"
    }
    $files = @(Get-Item -LiteralPath $Path)
}
else {
    $children = Get-ChildItem -LiteralPath $Path -File -Recurse:$Recurse
    $files = @($children | Where-Object { $_.Extension -in @('.html', '.htm') })
}

$vendorPrefix = $vendorPath.TrimEnd('\', '/') + [IO.Path]::DirectorySeparatorChar
$files = @($files | Where-Object {
    -not $_.FullName.StartsWith($vendorPrefix, [StringComparison]::OrdinalIgnoreCase)
})

if ($files.Count -eq 0) {
    Write-Warning "No HTML files found under: $Path"
    exit 0
}

$leftoverPattern = 'https?://(?:cdn\.tailwindcss\.com|unpkg\.com/lucide|cdn\.jsdelivr\.net/npm/(?:marked|mermaid|katex)|cdnjs\.cloudflare\.com/ajax/libs/highlight\.js|fonts\.(?:googleapis|gstatic)\.com)'

$changedFiles = 0
$totalReplacements = 0
$filesWithLeftovers = 0

Write-Host "Vendor directory: $vendorPath"
Write-Host "HTML files: $($files.Count)"
if ($DryRun) {
    Write-Host 'Mode: dry run (no files will be written)' -ForegroundColor Yellow
}

foreach ($file in $files) {
    Write-Host ''
    Write-Host "Processing: $($file.FullName)"

    $bytes = [IO.File]::ReadAllBytes($file.FullName)
    $hasUtf8Bom = ($bytes.Length -ge 3 -and $bytes[0] -eq 0xEF -and $bytes[1] -eq 0xBB -and $bytes[2] -eq 0xBF)
    $content = [IO.File]::ReadAllText($file.FullName, [Text.Encoding]::UTF8)
    $original = $content
    $relativeVendor = Get-RelativeVendorPath -FromDirectory $file.DirectoryName -ToDirectory $vendorPath
    $fileReplacements = 0

    foreach ($mapping in $Mappings) {
        $regex = [regex]::new($mapping.Pattern, [Text.RegularExpressions.RegexOptions]::IgnoreCase)
        $count = $regex.Matches($content).Count
        if ($count -eq 0) {
            continue
        }

        $replacement = $mapping.Replacement.Replace('{{VENDOR}}', $relativeVendor)
        $content = $regex.Replace($content, $replacement)
        $fileReplacements += $count
        Write-Host ("  [{0}] {1}" -f $count, $mapping.Name) -ForegroundColor Green
    }

    $knownLeftovers = [regex]::Matches($content, $leftoverPattern, [Text.RegularExpressions.RegexOptions]::IgnoreCase).Count

    if ($content -eq $original) {
        Write-Host '  No changes needed.' -ForegroundColor DarkGray
    }
    else {
        Write-Host "  Replacements: $fileReplacements"
        if ($DryRun) {
            Write-Host '  [DRY RUN] would write this file.' -ForegroundColor Yellow
        }
        else {
            if (-not $NoBackup) {
                $backupPath = Get-BackupPath -FilePath $file.FullName
                Copy-Item -LiteralPath $file.FullName -Destination $backupPath
                Write-Host "  Backup: $backupPath"
            }

            $encoding = New-Object System.Text.UTF8Encoding($hasUtf8Bom)
            [IO.File]::WriteAllText($file.FullName, $content, $encoding)
            Write-Host '  Written.' -ForegroundColor Green
        }

        $changedFiles++
        $totalReplacements += $fileReplacements
    }

    if ($knownLeftovers -gt 0) {
        $filesWithLeftovers++
        Write-Warning "  Known CDN URLs still present: $knownLeftovers. Add a mapping for the new dependency."
    }
}

Write-Host ''
Write-Host 'Summary'
Write-Host "  Files changed:  $changedFiles"
Write-Host "  Replacements:   $totalReplacements"
Write-Host "  Leftover files: $filesWithLeftovers"

if ($filesWithLeftovers -gt 0) {
    exit 1
}

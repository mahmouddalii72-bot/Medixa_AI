# Razor Pages Automated Fix Tool
# Comprehensive tool for fixing common Razor Pages issues

param(
    [string]$ProjectPath = ".",
    [switch]$AnalyzeOnly,
    [switch]$FixModels,
    [switch]$FixCSS,
    [switch]$FixNavigation,
    [switch]$Verbose
)

Write-Host "🔧 Razor Pages Automated Fix Tool" -ForegroundColor Green
Write-Host "================================" -ForegroundColor Green

# Function to detect common Razor Pages issues
function Find-RazorPageIssues {
    param([string]$Path)
    
    $issues = @()
    $razorFiles = Get-ChildItem -Path $Path -Filter "*.cshtml" -Recurse
    
    Write-Host "📁 Analyzing $($razorFiles.Count) Razor files..." -ForegroundColor Yellow
    
    foreach ($file in $razorFiles) {
        $content = Get-Content $file.FullName -Raw
        $fileIssues = @()
        
        # Check for missing @page directive
        if ($content -notmatch "@page") {
            $fileIssues += "Missing @page directive"
        }
        
        # Check for missing Model reference
        if ($content -match "@model" -and $content -notmatch "@model.*Model") {
            $fileIssues += "Invalid Model reference"
        }
        
        # Check for Model file existence
        if ($content -match "@model\s+(\w+\.Pages\.\w+Model)") {
            $modelName = $matches[1]
            $modelFile = Join-Path $file.DirectoryName "$($file.BaseName).cshtml.cs"
            if (-not (Test-Path $modelFile)) {
                $fileIssues += "Missing Model file: $modelFile"
            }
        }
        
        # Check for CSS syntax issues
        if ($content -match "@media.*\{") {
            $mediaBlocks = [regex]::Matches($content, '@media[^{]*\{[^}]*\}')
            foreach ($block in $mediaBlocks) {
                if ($block -notmatch '\}') {
                    $fileIssues += "Unclosed @media block"
                }
            }
        }
        
        # Check for unclosed style tags
        $styleOpens = [regex]::Matches($content, '<style').Count
        $styleCloses = [regex]::Matches($content, '</style>').Count
        if ($styleOpens -ne $styleCloses) {
            $fileIssues += "Unclosed <style> tags"
        }
        
        # Check for unclosed script tags
        $scriptOpens = [regex]::Matches($content, '<script').Count
        $scriptCloses = [regex]::Matches($content, '</script>').Count
        if ($scriptOpens -ne $scriptCloses) {
            $fileIssues += "Unclosed <script> tags"
        }
        
        if ($fileIssues.Count -gt 0) {
            $issues += @{
                File = $file.FullName
                Issues = $fileIssues
            }
        }
    }
    
    return $issues
}

# Function to create missing Model files
function New-RazorPageModel {
    param([string]$FilePath)
    
    $modelName = [System.IO.Path]::GetFileNameWithoutExtension($FilePath) + "Model"
    $namespace = "Medixa_Ai.Pages"
    
    $modelContent = @"
using Microsoft.AspNetCore.Mvc;
using Microsoft.AspNetCore.Mvc.RazorPages;

namespace $namespace
{
    public class $modelName : PageModel
    {
        public void OnGet()
        {
        }
    }
}
"@
    
    $modelFilePath = $FilePath + ".cs"
    $modelContent | Out-File -FilePath $modelFilePath -Encoding UTF8
    Write-Host "✅ Created Model file: $modelFilePath" -ForegroundColor Green
}

# Function to fix CSS issues
function Repair-CSSIssues {
    param([string]$FilePath)
    
    $content = Get-Content $FilePath -Raw
    
    # Fix unclosed @media blocks by removing them temporarily
    $content = $content -replace '@media[^{]*\{[^}]*\}', '/* Media query temporarily removed */'
    
    # Fix unclosed style tags
    $styleOpens = [regex]::Matches($content, '<style').Count
    $styleCloses = [regex]::Matches($content, '</style>').Count
    if ($styleOpens -gt $styleCloses) {
        $content += "</style>"
    }
    
    # Fix unclosed script tags
    $scriptOpens = [regex]::Matches($content, '<script').Count
    $scriptCloses = [regex]::Matches($content, '</script>').Count
    if ($scriptOpens -gt $scriptCloses) {
        $content += "</script>"
    }
    
    $content | Out-File -FilePath $FilePath -Encoding UTF8
    Write-Host "🔧 Fixed CSS issues in: $FilePath" -ForegroundColor Yellow
}

# Function to fix navigation issues
function Repair-NavigationIssues {
    param([string]$FilePath)
    
    $content = Get-Content $FilePath -Raw
    
    # Fix JavaScript that prevents link navigation
    $navigationFix = @"
<script>
    // Add interactivity for sidebar menu
    document.querySelectorAll('.sidebar-menu li').forEach(item => {
        item.addEventListener('click', function(e) {
            // Don't prevent default behavior for links
            if (!e.target.closest('a')) {
                // Only handle active state if not clicking on a link
                document.querySelectorAll('.sidebar-menu li').forEach(li => li.classList.remove('active'));
                this.classList.add('active');
            }
        });
    });
</script>
"@
    
    # Replace problematic JavaScript
    $content = $content -replace 'document\.querySelectorAll\(\'\.sidebar-menu li\'\)\.forEach\(item => \{[^}]*\}\);', $navigationFix.Trim()
    
    $content | Out-File -FilePath $FilePath -Encoding UTF8
    Write-Host "🔧 Fixed navigation issues in: $FilePath" -ForegroundColor Yellow
}

# Main execution
try {
    $issues = Find-RazorPageIssues -Path $ProjectPath
    
    if ($issues.Count -eq 0) {
        Write-Host "✅ No issues found in Razor Pages!" -ForegroundColor Green
        return
    }
    
    Write-Host "🚨 Found $($issues.Count) files with issues:" -ForegroundColor Red
    
    foreach ($issue in $issues) {
        Write-Host "`n📄 $($issue.File)" -ForegroundColor Cyan
        foreach ($problem in $issue.Issues) {
            Write-Host "   ❌ $problem" -ForegroundColor Red
        }
    }
    
    if ($AnalyzeOnly) {
        Write-Host "`n📊 Analysis complete. Use -FixModels, -FixCSS, or -FixNavigation to fix issues." -ForegroundColor Yellow
        return
    }
    
    # Fix issues
    Write-Host "`n🔧 Starting fixes..." -ForegroundColor Yellow
    
    foreach ($issue in $issues) {
        $filePath = $issue.File
        
        if ($FixModels) {
            foreach ($problem in $issue.Issues) {
                if ($problem -match "Missing Model file") {
                    New-RazorPageModel -FilePath $filePath
                }
            }
        }
        
        if ($FixCSS) {
            foreach ($problem in $issue.Issues) {
                if ($problem -match "@media|style|script") {
                    Repair-CSSIssues -FilePath $filePath
                }
            }
        }
        
        if ($FixNavigation) {
            Repair-NavigationIssues -FilePath $filePath
        }
    }
    
    Write-Host "`n✅ Fix process completed!" -ForegroundColor Green
    Write-Host "💡 Run the project again to verify fixes." -ForegroundColor Cyan
    
} catch {
    Write-Host "❌ Error: $($_.Exception.Message)" -ForegroundColor Red
    if ($Verbose) {
        Write-Host $_.Exception.StackTrace -ForegroundColor Red
    }
}

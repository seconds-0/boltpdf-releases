<#
.SYNOPSIS
  Comprehensive real-Windows verification & benchmark suite for BoltPDF.exe.
  Runs on both ephemeral AWS GPU Windows VMs (hardware D3D11 + DirectComposition)
  and GitHub Actions windows-latest runners (software D3D11 WARP).
#>
param(
    [Parameter(Mandatory=$true)][string]$ExePath,
    [string]$ProbePath = "",
    [Parameter(Mandatory=$true)][string]$PdfPath,
    [string]$OutDir = "$env:TEMP\boltpdf-real-verify",
    [switch]$TestSelfUpdate,
    [string]$OldExeUrl = "https://github.com/seconds-0/boltpdf-releases/releases/download/v0.4.6/BoltPDF-0.4.6-win-x64.exe",
    [string]$ExpectedNewSha256 = ""
)

$ErrorActionPreference = "Stop"
New-Item -ItemType Directory -Force -Path $OutDir | Out-Null
$CacheDir = Join-Path $OutDir "cache"
New-Item -ItemType Directory -Force -Path $CacheDir | Out-Null

Write-Host "=== 0. Windows Host & GPU Inventory ==="
$os = Get-CimInstance Win32_OperatingSystem
$cpu = Get-CimInstance Win32_Processor | Select-Object -First 1
$gpus = Get-CimInstance Win32_VideoController | Select-Object Name, DriverVersion, AdapterRAM
Write-Host ("OS:  {0} ({1})" -f $os.Caption, $os.Version)
Write-Host ("CPU: {0} ({1} cores / {2} logical)" -f $cpu.Name.Trim(), $cpu.NumberOfCores, $cpu.NumberOfLogicalProcessors)
foreach ($g in $gpus) {
    Write-Host ("GPU: {0} (driver {1})" -f $g.Name, $g.DriverVersion)
}

function Invoke-Checked {
    param([string]$Label, [string]$File, [string[]]$ArgList)
    Write-Host "`n=== $Label ==="
    $p = Start-Process -FilePath $File -ArgumentList $ArgList -NoNewWindow -Wait -PassThru `
        -RedirectStandardOutput (Join-Path $OutDir "last_stdout.txt") `
        -RedirectStandardError (Join-Path $OutDir "last_stderr.txt")
    $stdout = Get-Content -Raw (Join-Path $OutDir "last_stdout.txt") -ErrorAction SilentlyContinue
    $stderr = Get-Content -Raw (Join-Path $OutDir "last_stderr.txt") -ErrorAction SilentlyContinue
    if ($stdout) { Write-Host $stdout.TrimEnd() }
    if ($stderr) { Write-Host "[stderr] $($stderr.TrimEnd())" }
    if ($p.ExitCode -ne 0) {
        throw "$Label failed with exit code $($p.ExitCode)"
    }
    return $stdout
}

# 1. D3D11 Hardware/WARP Probe
if ($ProbePath -and (Test-Path $ProbePath)) {
    Invoke-Checked "1. D3D11 Probe" $ProbePath @($PdfPath) | Out-Null
}

# 2. Headless Benches (native x86-64, no emulation!)
Invoke-Checked "2. Cache Invalidation Bench" $ExePath @($PdfPath, "--bench", "invalidation", "--cache-root", $CacheDir, "--headless") | Out-Null
Invoke-Checked "3. Features Bench" $ExePath @($PdfPath, "--bench", "features", "--cache-root", $CacheDir, "--headless") | Out-Null
Invoke-Checked "4. Populate Cache Bench" $ExePath @($PdfPath, "--bench", "populate", "--cache-root", $CacheDir, "--headless") | Out-Null
Invoke-Checked "5. Warm Reopen Bench" $ExePath @($PdfPath, "--bench", "open", "--cache", "--cache-root", $CacheDir, "--headless") | Out-Null
Invoke-Checked "6. Scrub Bench (0% blank gate)" $ExePath @($PdfPath, "--bench", "scrub", "--cache", "--cache-root", $CacheDir, "--headless") | Out-Null

# 7. Headless Screenshots (Dark + Light + Welcome)
$shotDark = Join-Path $OutDir "headless-dark.png"
$shotLight = Join-Path $OutDir "headless-light.png"
$shotWelcome = Join-Path $OutDir "headless-welcome.png"
Invoke-Checked "7a. Headless Dark Screenshot" $ExePath @($PdfPath, "--screenshot", $shotDark, "--appearance", "dark", "--hud", "--headless") | Out-Null
Invoke-Checked "7b. Headless Light Screenshot" $ExePath @($PdfPath, "--screenshot", $shotLight, "--appearance", "light", "--headless") | Out-Null
Invoke-Checked "7c. Headless Welcome Screenshot" $ExePath @("--welcome", "--screenshot", $shotWelcome, "--appearance", "dark", "--headless") | Out-Null

# 8. Real Interactive Win32 Window Lifecycle, Resize Deadlock, Idle CPU, Pipe Handoff & Clean Exit
Write-Host "`n=== 8. Live Interactive Win32 Window Lifecycle & Idle CPU Test ==="
Add-Type -AssemblyName System.Drawing
Add-Type -TypeDefinition @"
using System;
using System.Drawing;
using System.Runtime.InteropServices;

public static class Win32Test {
    public const uint WM_NULL = 0x0000;
    public const uint WM_CLOSE = 0x0010;
    public const uint WM_KEYDOWN = 0x0100;
    public const uint WM_KEYUP = 0x0101;
    public const uint WM_CHAR = 0x0102;
    public const uint WM_NCHITTEST = 0x0084;
    public const uint SMTO_ABORTIFHUNG = 0x0002;
    public const int SW_RESTORE = 9;
    public const int SW_MAXIMIZE = 3;
    public const int SW_MINIMIZE = 6;
    public const uint PW_RENDERFULLCONTENT = 0x00000002;

    [StructLayout(LayoutKind.Sequential)]
    public struct RECT { public int Left, Top, Right, Bottom; }

    [DllImport("user32.dll", CharSet = CharSet.Unicode)]
    public static extern IntPtr FindWindowW(string cls, string title);

    public static IntPtr FindBoltWindow() {
        return FindWindowW("BoltPDFMainWindow", null);
    }

    [DllImport("user32.dll")]
    public static extern bool MoveWindow(IntPtr hWnd, int X, int Y, int nWidth, int nHeight, bool bRepaint);

    [DllImport("user32.dll")]
    public static extern bool ShowWindow(IntPtr hWnd, int nCmdShow);

    [DllImport("user32.dll")]
    public static extern bool GetWindowRect(IntPtr hWnd, out RECT lpRect);

    [DllImport("user32.dll")]
    public static extern IntPtr SendMessageTimeoutW(IntPtr hWnd, uint Msg, IntPtr wParam, IntPtr lParam,
        uint fuFlags, uint uTimeout, out IntPtr lpdwResult);

    [DllImport("user32.dll")]
    public static extern bool PostMessageW(IntPtr hWnd, uint Msg, IntPtr wParam, IntPtr lParam);

    [DllImport("user32.dll")]
    public static extern bool PrintWindow(IntPtr hWnd, IntPtr hdcBlt, uint nFlags);

    [DllImport("user32.dll")]
    public static extern bool SetForegroundWindow(IntPtr hWnd);

    [DllImport("user32.dll")]
    public static extern void keybd_event(byte bVk, byte bScan, uint dwFlags, UIntPtr dwExtraInfo);

    public static bool Ping(IntPtr hwnd, uint timeoutMs) {
        IntPtr res;
        return SendMessageTimeoutW(hwnd, WM_NULL, IntPtr.Zero, IntPtr.Zero, SMTO_ABORTIFHUNG, timeoutMs, out res) != IntPtr.Zero;
    }

    public static int HitTest(IntPtr hwnd, int screenX, int screenY) {
        IntPtr res;
        IntPtr lp = (IntPtr)(((screenY & 0xFFFF) << 16) | (screenX & 0xFFFF));
        if (SendMessageTimeoutW(hwnd, WM_NCHITTEST, IntPtr.Zero, lp, SMTO_ABORTIFHUNG, 1000, out res) == IntPtr.Zero)
            return -999;
        return res.ToInt32();
    }

    public static bool CaptureWindow(IntPtr hwnd, string outPath) {
        RECT r;
        if (!GetWindowRect(hwnd, out r)) return false;
        int w = Math.Max(1, r.Right - r.Left);
        int h = Math.Max(1, r.Bottom - r.Top);
        using (var bmp = new Bitmap(w, h)) {
            using (var g = Graphics.FromImage(bmp)) {
                IntPtr hdc = g.GetHdc();
                bool ok = PrintWindow(hwnd, hdc, PW_RENDERFULLCONTENT);
                g.ReleaseHdc(hdc);
                if (!ok) {
                    g.CopyFromScreen(r.Left, r.Top, 0, 0, new Size(w, h));
                }
            }
            bmp.Save(outPath, System.Drawing.Imaging.ImageFormat.Png);
        }
        return true;
    }
}
"@ -ReferencedAssemblies System.Drawing

$app = Start-Process -FilePath $ExePath -ArgumentList @($PdfPath, "--cache-root", $CacheDir) -PassThru
$hwnd = [IntPtr]::Zero
for ($i = 0; $i -lt 100; $i++) {
    Start-Sleep -Milliseconds 100
    if ($app.HasExited) { throw "BoltPDF.exe exited unexpectedly on launch with code $($app.ExitCode)" }
    $hwnd = [Win32Test]::FindBoltWindow()
    if ($hwnd -ne [IntPtr]::Zero) { break }
}
if ($hwnd -eq [IntPtr]::Zero) {
    $app | Stop-Process -Force -ErrorAction SilentlyContinue
    throw "Timed out waiting for BoltPDFMainWindow HWND"
}
Write-Host ("Window created: HWND=0x{0:X}" -f $hwnd.ToInt64())

Start-Sleep -Milliseconds 1200
if (-not [Win32Test]::Ping($hwnd, 2000)) { throw "Window hung after initial render" }
Write-Host "Initial render responsive: OK"

# Capture live windowed screenshot before resize
$liveShot1 = Join-Path $OutDir "live-window-1280x800.png"
[Win32Test]::CaptureWindow($hwnd, $liveShot1) | Out-Null

# Rapid resize stress test (would immediately deadlock on v0.4.6!)
$sizes = @(
    @(1600, 950),
    @(960, 720),
    @(1440, 860),
    @(1280, 800)
)
foreach ($sz in $sizes) {
    [Win32Test]::MoveWindow($hwnd, 40, 40, $sz[0], $sz[1], $true) | Out-Null
    Start-Sleep -Milliseconds 250
    if ($app.HasExited) { throw "BoltPDF crashed during resize to $($sz[0])x$($sz[1]) (exit=$($app.ExitCode))" }
    if (-not [Win32Test]::Ping($hwnd, 2000)) { throw "DEADLOCK detected on resize to $($sz[0])x$($sz[1])" }
}
Write-Host "4x rapid WM_SIZE resize test (zero deadlock / zero crash): OK"

# Maximize -> Restore -> Minimize -> Restore
[Win32Test]::ShowWindow($hwnd, [Win32Test]::SW_MAXIMIZE) | Out-Null
Start-Sleep -Milliseconds 350
if (-not [Win32Test]::Ping($hwnd, 2000)) { throw "DEADLOCK on maximize" }
[Win32Test]::ShowWindow($hwnd, [Win32Test]::SW_RESTORE) | Out-Null
Start-Sleep -Milliseconds 350
if (-not [Win32Test]::Ping($hwnd, 2000)) { throw "DEADLOCK on restore from maximize" }
[Win32Test]::ShowWindow($hwnd, [Win32Test]::SW_MINIMIZE) | Out-Null
Start-Sleep -Milliseconds 450
if (-not [Win32Test]::Ping($hwnd, 2000)) { throw "DEADLOCK on minimize" }
[Win32Test]::ShowWindow($hwnd, [Win32Test]::SW_RESTORE) | Out-Null
Start-Sleep -Milliseconds 400
if (-not [Win32Test]::Ping($hwnd, 2000)) { throw "DEADLOCK on restore from minimize" }
Write-Host "Maximize / Minimize / Restore lifecycle: OK"

# Capture post-resize live window screenshot
$liveShot2 = Join-Path $OutDir "live-window-post-resize.png"
[Win32Test]::CaptureWindow($hwnd, $liveShot2) | Out-Null

# Check WM_NCHITTEST border & maximize Snap Layout button
$rect = New-Object Win32Test+RECT
[Win32Test]::GetWindowRect($hwnd, [ref]$rect) | Out-Null
$htRight = [Win32Test]::HitTest($hwnd, $rect.Right - 2, ($rect.Top + $rect.Bottom) / 2)
Write-Host ("WM_NCHITTEST right edge = {0} (expect 11 = HTRIGHT)" -f $htRight)
if ($htRight -ne 11) { throw "Unexpected WM_NCHITTEST right edge: $htRight" }

# Single-instance named pipe handoff test
$second = Start-Process -FilePath $ExePath -ArgumentList @($PdfPath) -PassThru
if (-not $second.WaitForExit(4000)) {
    $second | Stop-Process -Force -ErrorAction SilentlyContinue
    throw "Second instance failed to hand off via named pipe within 4s"
}
if ($second.ExitCode -ne 0) { throw "Second instance exited with $($second.ExitCode)" }
if (-not [Win32Test]::Ping($hwnd, 2000)) { throw "First instance hung after named-pipe handoff" }
Write-Host "Single-instance named pipe handoff: OK"

# Idle CPU test (wait for background micro-bake/search indexing to settle, then sample 3s)
Start-Sleep -Seconds 3
$app.Refresh()
$cpu0 = $app.TotalProcessorTime.TotalMilliseconds
$t0 = [DateTime]::UtcNow
Start-Sleep -Seconds 3
$app.Refresh()
$cpu1 = $app.TotalProcessorTime.TotalMilliseconds
$wallMs = ([DateTime]::UtcNow - $t0).TotalMilliseconds
$cpuPct = (($cpu1 - $cpu0) / $wallMs) * 100.0
Write-Host ("Idle CPU over {0:F0} ms: {1:F1} ms CPU ({2:F2}% of 1 core)" -f $wallMs, ($cpu1 - $cpu0), $cpuPct)
if ($cpuPct -gt 15.0) {
    Write-Warning ("Idle CPU higher than expected ({0:F2}%); background indexing may still be running" -f $cpuPct)
}

# Clean WM_CLOSE shutdown test
[Win32Test]::PostMessageW($hwnd, [Win32Test]::WM_CLOSE, [IntPtr]::Zero, [IntPtr]::Zero) | Out-Null
if (-not $app.WaitForExit(5000)) {
    $app | Stop-Process -Force -ErrorAction SilentlyContinue
    throw "BoltPDF did not exit cleanly within 5s of WM_CLOSE"
}
if ($app.ExitCode -ne 0) { throw "BoltPDF exited with non-zero code $($app.ExitCode) after WM_CLOSE" }
Write-Host "Graceful WM_CLOSE exit (code 0): OK"

# 9. Optional Live End-to-End Self-Update Test (v0.4.6 -> latest)
if ($TestSelfUpdate) {
    Write-Host "`n=== 9. Live End-to-End Self-Update Test (v0.4.6 -> latest) ==="
    $updDir = Join-Path $OutDir "self-update-test"
    New-Item -ItemType Directory -Force -Path $updDir | Out-Null
    $updExe = Join-Path $updDir "BoltPDF.exe"
    Invoke-WebRequest -Uri $OldExeUrl -OutFile $updExe -UseBasicParsing
    $oldHash = (Get-FileHash -Algorithm SHA256 $updExe).Hash.ToLower()
    Write-Host "Downloaded v0.4.6 BoltPDF.exe (sha256=$oldHash)"

    $uproc = Start-Process -FilePath $updExe -PassThru
    $uhwnd = [IntPtr]::Zero
    for ($i = 0; $i -lt 100; $i++) {
        Start-Sleep -Milliseconds 100
        $uhwnd = [Win32Test]::FindBoltWindow()
        if ($uhwnd -ne [IntPtr]::Zero) { break }
    }
    if ($uhwnd -eq [IntPtr]::Zero) { throw "v0.4.6 window did not appear for self-update test" }
    # Give silent background update check time to fetch win-latest.json
    Start-Sleep -Seconds 3
    # Trigger Ctrl+K -> type "update" -> Enter via PostMessage / keybd_event
    [Win32Test]::SetForegroundWindow($uhwnd) | Out-Null
    Start-Sleep -Milliseconds 200
    [Win32Test]::keybd_event(0x11, 0, 0, [UIntPtr]::Zero) # VK_CONTROL down
    [Win32Test]::keybd_event(0x4B, 0, 0, [UIntPtr]::Zero) # 'K' down
    [Win32Test]::keybd_event(0x4B, 0, 2, [UIntPtr]::Zero) # 'K' up
    [Win32Test]::keybd_event(0x11, 0, 2, [UIntPtr]::Zero) # VK_CONTROL up
    Start-Sleep -Milliseconds 300
    foreach ($c in "update".ToCharArray()) {
        [Win32Test]::PostMessageW($uhwnd, [Win32Test]::WM_CHAR, [IntPtr][int]$c, [IntPtr]::Zero) | Out-Null
        Start-Sleep -Milliseconds 40
    }
    Start-Sleep -Milliseconds 200
    [Win32Test]::PostMessageW($uhwnd, [Win32Test]::WM_CHAR, [IntPtr]13, [IntPtr]::Zero) | Out-Null

    # Wait up to 35s for download + SHA-256 verify + swap + relaunch
    $upgraded = $false
    $newHash = ""
    for ($i = 0; $i -lt 70; $i++) {
        Start-Sleep -Milliseconds 500
        if (Test-Path $updExe) {
            try {
                $curHash = (Get-FileHash -Algorithm SHA256 $updExe).Hash.ToLower()
                if ($curHash -ne $oldHash) {
                    $newHash = $curHash
                    $upgraded = $true
                    break
                }
            } catch {}
        }
    }
    if ($upgraded) {
        Write-Host "Binary replaced on disk! new sha256=$newHash"
        if ($ExpectedNewSha256 -and ($newHash -ne $ExpectedNewSha256.ToLower())) {
            throw "Upgraded binary sha256 mismatch: got $newHash expected $ExpectedNewSha256"
        }
    }
    # Close any relaunched BoltPDF instance cleanly
    Start-Sleep -Seconds 2
    Get-Process -Name "BoltPDF" -ErrorAction SilentlyContinue | ForEach-Object {
        if ($_.MainWindowHandle -ne [IntPtr]::Zero) {
            [Win32Test]::PostMessageW($_.MainWindowHandle, [Win32Test]::WM_CLOSE, [IntPtr]::Zero, [IntPtr]::Zero) | Out-Null
        }
    }
    Start-Sleep -Seconds 2
    Get-Process -Name "BoltPDF" -ErrorAction SilentlyContinue | Stop-Process -Force -ErrorAction SilentlyContinue
    if (-not $upgraded) {
        throw "Self-update did not replace BoltPDF.exe within 35s"
    }
    Write-Host "Live end-to-end self-update (WinHTTP + BCrypt SHA-256 + swap + relaunch): OK"
}

Write-Host "`nALL REAL-WINDOWS VERIFICATION GATES PASSED!"

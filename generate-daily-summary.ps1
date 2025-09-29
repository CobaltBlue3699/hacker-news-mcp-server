# 這個 PowerShell 腳本會先啟動 MCP 伺服器，執行 gemini cli，然後確保伺服器被關閉。

# --- 設定 ---
$TimeoutSeconds = 15
$Port = 3000
$OutputFile = "$HOME\Desktop\hacker_news_summary.md"
# ---

# 取得腳本所在的目錄，並切換過去
try {
    Set-Location -Path $PSScriptRoot
} catch {
    Write-Error "無法切換到腳本所在目錄。"
    exit 1
}

$serverProcess = $null

try {
    # 步驟 1: 啟動 MCP 伺服器並放到背景執行
    Write-Host "正在啟動 Hacker News MCP 伺服器..."
    # 在 Windows 上，明確透過 cmd.exe 來執行 npm.cmd 可以避免 "Win32 application" 錯誤
    $serverProcess = Start-Process "cmd.exe" -ArgumentList "/c npm start" -NoNewWindow -PassThru
    Write-Host "伺服器已啟動，PID 為 $($serverProcess.Id)。"

    # 步驟 2: 等待伺服器就緒
    Write-Host "正在等待伺服器在 port $Port 上就緒..."
    $stopwatch = [System.Diagnostics.Stopwatch]::StartNew()
    $serverReady = $false

    while ($stopwatch.Elapsed.TotalSeconds -lt $TimeoutSeconds) {
        # 使用 Test-NetConnection 安靜地測試 port 是否開啟
        if (Test-NetConnection -ComputerName "localhost" -Port $Port -WarningAction SilentlyContinue) {
            Write-Host "伺服器已就緒！"
            $serverReady = $true
            break
        }
        Write-Host "等待伺服器... ($([math]::Round($stopwatch.Elapsed.TotalSeconds))/$TimeoutSeconds)"
        Start-Sleep -Seconds 1
    }

    # 如果超時後伺服器仍未就緒，則報錯
    if (-not $serverReady) {
        throw "錯誤：伺服器在 $TimeoutSeconds 秒內未能啟動。"
    }

    # 步驟 3: 執行 Gemini CLI 以產生摘要
    Write-Host "正在執行 Gemini CLI 以產生摘要..."
    $prompt = "我是一位全端工程師，請從 Hacker News 的熱門新聞前 20 筆中，幫我分析並整理出我可能最感興趣的內容，記得附上News連結。"
    
    # 核心修正：設定主控台輸出編碼為 UTF-8，以正確解碼外部程式 (gemini) 的輸出流
    [Console]::OutputEncoding = [System.Text.Encoding]::UTF8

    # 執行 gemini 指令並將輸出儲存到檔案
    gemini -y $prompt | Out-File -FilePath $OutputFile -Encoding utf8

    Write-Host "任務完成。"

}
catch {
    # 如果 try 區塊中發生任何錯誤，顯示錯誤訊息
    Write-Error $_.Exception.Message
}
finally {
    # 步驟 4: 清理並關閉伺服器
    # 這個區塊無論成功或失敗都會執行
    Write-Host "正在尋找並關閉在 port $Port 上的伺服器..."
    try {
        $connection = Get-NetTCPConnection -LocalPort $Port -State Listen -ErrorAction Stop
        if ($connection) {
            $pidToKill = $connection.OwningProcess
            Write-Host "找到伺服器 (PID: $pidToKill)，正在關閉..."
            Stop-Process -Id $pidToKill -Force
            Write-Host "伺服器已關閉。"
        } else {
            Write-Host "在 port $Port 上找不到正在執行的伺服器。"
        }
    } catch {
        Write-Host "在 port $Port 上找不到正在執行的伺服器，或檢查時發生錯誤。"
    }
    
    if (Test-Path $OutputFile) {
        Write-Host "每日摘要已產生於 $OutputFile"
    }
}
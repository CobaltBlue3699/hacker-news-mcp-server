#!/bin/bash
# 這個腳本會先啟動 MCP 伺服器，執行 gemini cli，然後關閉伺服器。

# 取得腳本所在的目錄，並切換過去
cd "$(dirname "$0")"

# 定義一個函數來關閉伺服器
cleanup() {
    echo "正在尋找並關閉在 3000 port 上的伺服器..."
    # 使用 lsof 找到監聽 3000 port 的進程 PID
    SERVER_PID_TO_KILL=$(lsof -t -i:3000)
    if [ -n "$SERVER_PID_TO_KILL" ]; then
        # 關閉該進程
        kill "$SERVER_PID_TO_KILL"
        echo "伺服器 (PID: $SERVER_PID_TO_KILL) 已關閉。"
    else
        echo "在 3000 port 上找不到正在執行的伺服器。"
    fi
}

echo "正在啟動 Hacker News MCP 伺服器..."
# 啟動 MCP 伺服器並放到背景執行
npm start &

# 設置陷阱(trap)，確保在腳本因任何原因退出時，都會執行 cleanup 函數
trap 'echo "腳本意外終止。"; cleanup' EXIT

echo "伺服器已啟動，PID 為 $SERVER_PID。正在等待伺服器就緒..."

# 使用迴圈檢查伺服器是否已在 3000 port 上監聽，最多等待 15 秒
for i in {1..15}; do
    # 使用 nc (netcat) 檢查本機的 3000 port 是否開啟
    if nc -z localhost 3000; then
        echo "伺服器已就緒！"
        break
    fi
    echo "等待伺服器... ($i/15)"
    sleep 1
done

# 如果 15 秒後伺服器仍未就緒，則報錯並退出
if ! nc -z localhost 3000; then
    echo "錯誤：伺服器在 15 秒內未能啟動。"
    cleanup # 呼叫 cleanup 函數來關閉可能已部分啟動的進程
    exit 1
fi

echo "正在執行 Gemini CLI 以產生摘要..."
# 執行 gemini 指令 (假設 gemini 已在系統 PATH 中)
gemini -y "我是一位全端工程師，請從 Hacker News 的熱門新聞前 20 筆中，幫我分析並整理出我可能最感興趣的內容，記得附上News連結。" > ~/Desktop/hacker_news_summary.md

echo "任務完成。"
# 正常結束前執行清理
cleanup

# 移除陷阱，因為我們已經正常關閉了伺服器
trap - EXIT

echo "每日摘要已產生於 ~/hacker_news_summary.txt"
# 專案任務清單 (TODO)

這份文件追蹤了 Hacker News MCP 伺服器專案的開發任務。

## 階段一：專案基礎設定

- [x] 初始化 NestJS 專案
- [x] 設定 ESLint 與 Prettier
- [x] 撰寫 `README.md`
- [x] 新增 `LICENSE` 檔案
- [ ] 設定環境變數管理 (例如：`.env` 檔案)

## 階段二：Hacker News API 整合

- [ ] 建立 `HackerNewsService` 用於與官方 API 互動
- [ ] 定義 Story 與 Comment 的資料傳輸物件 (DTO) 或介面 (Interface)
- [ ] 實作獲取 Top Stories 的方法
- [ ] 實作獲取 New Stories 的方法
- [ ] 實作獲取 Best Stories 的方法
- [ ] 實作獲取單一 Story 內容與留言的方法
- [ ] 整合更完善的錯誤處理機制

## 階段三：MCP 協定實作

- [ ] 建立符合 MCP 規範的 `McpController`
- [ ] 實作 `/` (Service Discovery) 端點
- [ ] 實作 `/functions` (Function Discovery) 端點
- [ ] 實作 `/invoke` 端點來執行 `HackerNewsService` 中的方法
- [ ] 處理 MCP 規範的請求驗證與錯誤回覆

## 階段四：效能與健壯性

- [ ] 整合快取機制 (Caching) 以加速 API 回應
- [ ] 整合日誌記錄 (Logging) 以利於追蹤與除錯

## 階段五：測試

- [ ] 為 `HackerNewsService` 撰寫單元測試 (Unit Tests)
- [ ] 為 `McpController` 撰寫單元測試
- [ ] 撰寫端對端測試 (E2E Tests) 模擬完整的 MCP 請求

## 階段六：文件與部署

- [ ] 在 `README.md` 中補充 API 使用範例
- [ ] 準備 Dockerfile 以利容器化部署
- [ ] 完成最終的程式碼審查 (Code Review)
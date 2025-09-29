# 專案任務清單 (TODO)

這份文件追蹤了 Hacker News MCP 伺服器專案的開發任務。

## 階段一：專案基礎設定

- [x] 初始化 NestJS 專案
- [x] 設定 ESLint 與 Prettier
- [x] 撰寫 `README.md`
- [x] 新增 `LICENSE` 檔案
- [ ] 設定環境變數管理 (例如：`.env` 檔案)

## 階段二：Hacker News API 整合

- [x] 建立 `HackerNewsService` 用於與官方 API 互動
- [x] 定義 Story 與 Comment 的資料傳輸物件 (DTO) 或介面 (Interface)
- [x] 實作獲取 Top Stories 的方法
- [ ] 實作獲取 New Stories 的方法
- [ ] 實作獲取 Best Stories 的方法
- [x] 實作獲取單一 Story 內容與留言的方法
- [ ] 整合更完善的錯誤處理機制

## 階段三：效能與健壯性

- [ ] 整合快取機制 (Caching) 以加速 API 回應
- [ ] 整合日誌記錄 (Logging) 以利於追蹤與除錯

## 階段四：測試

- [x] 為 `HackerNewsService` 撰寫單元測試 (Unit Tests)
- [] 撰寫端對端測試 (E2E Tests) 模擬完整的 MCP 請求

## 階段五：文件與部署

- [ ] 在 `README.md` 中補充 API 使用範例
- [ ] 準備 Dockerfile 以利容器化部署
- [ ] 完成最終的程式碼審查 (Code Review)
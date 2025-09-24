# 專案：Hacker News MCP 伺服器

## 摘要

本專案旨在開發一個遵循模型上下文協定（Model Context Protocol, MCP）的伺服器。此伺服器將作為一個中介層，讓大型語言模型（LLM）能夠安全、快速地存取 Hacker News 的即時資訊，從而提供更具時效性與價值的回覆。

## 核心問題

大型語言模型的知識有其時間限制，無法即時獲取如 Hacker News 這類新聞網站的最新動態。本專案透過 MCP 伺服器，為模型提供了一個標準化的介面來查詢最新資訊，解決了資訊延遲的問題。

## 主要功能

- **獲取熱門新聞 (Top Stories)**
- **獲取最新新聞 (New Stories)**
- **獲取精選新聞 (Best Stories)**
- **獲取特定新聞的內文與留言 (Story content and comments)**

## 技術選型

- **框架：** NestJS
- **語言：** TypeScript

## 架構參考

本專案將參考 [rekog-labs/MCP-Nest](https://github.com/rekog-labs/MCP-Nest) 的實作，以確保伺服器遵循 MCP 的最佳實踐與設計模式。
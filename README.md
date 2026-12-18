# VLESS + TLS 自架學習範例

在自己的主機（VPS / 雲端主機）上架設 Xray VLESS + TLS 代理的學習範例。
適用於個人合法用途：加密連線、存取自己有權使用的服務。

## 原理
- Xray 是代理核心，VLESS 是協議，UUID 是密碼。
- TLS 讓流量外觀像一般 HTTPS 連線。
- 流量路徑：你的裝置 -> (TLS 加密) -> 你的主機 -> 目標網站。
- 主機看得到你連去哪個網站，但 HTTPS 內容仍加密。

## 檔案
- `install.sh`：在 Ubuntu/Debian 主機上一鍵安裝 Xray 並產生設定。
- `config.example.json`：Xray 設定範例（把 UUID 換成你自己的）。

## 使用方式
1. 準備一台自己的主機（例如 Oracle / Google Cloud / AWS / 任何 VPS），開放 TCP 443。
2. 把 `install.sh` 上傳到主機執行：`bash install.sh`
3. 腳本會輸出 vless:// 連結，匯入 v2rayN / v2rayNG / Shadowrocket 即可。

## 注意
- 只部署在你自己擁有或有權使用的主機上。
- 不要把 UUID 分享給別人；外流就重新產生。
- 遵守主機供應商的使用政策與當地法規。

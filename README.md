# RFID_system 後端

## 客戶端更新流程

RFID 客戶端會到這個 repo 的 `update/` 資料夾抓更新檔。要發新版時：

### 1. 上傳更新檔到 GitHub

1. 打開 repo，確認分支是 `main`，點進 `update/` 資料夾
2. 點右上 **Add file → Upload files**
3. 把新的 `update.xml` 和 `RFIDSys.zip` 拖進去（檔名相同會直接覆蓋）
4. 選 **Commit directly to the `main` branch**，按 **Commit changes**

> - 檔名大小寫要一致：`RFIDSys.zip`（S 大寫），和 `update.xml` 裡的 `<AppName>RFIDSys</AppName>` 對應
> - 網頁上傳單檔上限 25 MB，超過要改用 git 或 GitHub Desktop
> - 如果 `update/` 資料夾還不存在：在電腦建一個 `update` 資料夾放入兩個檔案，整個資料夾拖進上傳區

### 2. 在 Coolify 重新部署

1. 打開 Coolify → 專案 **RFID** → **production**
2. 點服務 **r-f-i-d_system:main-5sq2rnxdeqxlqwilob8vk3nb**（網域 `rfid.172.237.11.98.sslip.io`）
   - 不是 `r-f-i-d_dist`，那是另一個服務
3. 按右上角 **Redeploy**
4. 等右側 log 出現 `Rolling update completed`、狀態變 **Finished**（約 1 分鐘）

### 3. 確認

在 RFID 客戶端執行檢查更新，確認抓到的版本號和 `update.xml` 裡的 `<AppVersion>` 一致。

## update.xml 格式

```xml
<?xml version="1.0" encoding="utf-8"?>
<UpdateInfo>
  <AppName>RFIDSys</AppName>
  <AppVersion>26.12.07.1</AppVersion>
  <Desc>1、更新說明</Desc>
</UpdateInfo>
```

## 資料庫備份與還原

見 [docs/資料庫備份與還原.md](docs/資料庫備份與還原.md)：Coolify MySQL 備份設定、還原、本地資料匯入雲端的步驟與常見錯誤。

## 雲端網址與切換

- 系統網頁：http://zhichuan.172.237.11.98.sslip.io/
- 後端服務（PDA、通道門、結算台連這個）：http://rfid.172.237.11.98.sslip.io/

從本地切到雲端的步驟見 [docs/雲端系統切換.md](docs/雲端系統切換.md)。

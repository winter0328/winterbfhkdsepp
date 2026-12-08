---
title: HKDSE PastPaper System
emoji: 🎓
colorFrom: indigo
colorTo: blue
sdk: docker
app_port: 7860
pinned: false
---

# HKDSE 智能操卷系統（24/7 雲端版）

本 Space 連接 Cloudflare R2 免費試卷庫（10GB 免費額度、無限下載流量），熄咗電腦一樣 24 小時全天候支援電腦、iPad、電話及朋友同時操卷！

請於 Space Settings -> **Variables and secrets** 設定以下 Secrets：
- `CLOUD_MODE` = `true`
- `R2_ACCOUNT_ID`
- `R2_ACCESS_KEY_ID`
- `R2_SECRET_ACCESS_KEY`
- `R2_BUCKET_NAME`（例：`hkdse-pastpapers`）
- `GEMINI_API_KEY`（選填，AI 閱卷員用）

#!/usr/bin/env bash
# 在自己的 Ubuntu/Debian 主機上安裝 Xray (VLESS + TLS, 自簽憑證範例)
set -e
# 1) 安裝 Xray 官方腳本
bash -c "$(curl -L https://github.com/XTLS/Xray-install/raw/main/install-release.sh)" @ install
# 2) 產生 UUID 與自簽憑證
UUID=$(cat /proc/sys/kernel/random/uuid)
mkdir -p /usr/local/etc/xray
openssl req -x509 -newkey rsa:2048 -nodes -days 3650 \
  -keyout /usr/local/etc/xray/key.pem -out /usr/local/etc/xray/cert.pem \
  -subj "/CN=example.com"
# 3) 寫入設定
cat > /usr/local/etc/xray/config.json <<JSON
{
  "log": {"loglevel": "warning"},
  "inbounds": [{
    "port": 443,
    "protocol": "vless",
    "settings": {"clients": [{"id": "$UUID"}], "decryption": "none"},
    "streamSettings": {
      "network": "tcp",
      "security": "tls",
      "tlsSettings": {"certificates": [{
        "certificateFile": "/usr/local/etc/xray/cert.pem",
        "keyFile": "/usr/local/etc/xray/key.pem"
      }]}
    }
  }],
  "outbounds": [{"protocol": "freedom"}]
}
JSON
systemctl restart xray
IP=$(curl -s ifconfig.me)
echo "vless://$UUID@$IP:443?encryption=none&security=tls&type=tcp&sni=example.com&allowInsecure=1#my-vless"
echo "把上面連結匯入 v2rayN 即可。自簽憑證需 allowInsecure，正式使用建議綁域名用 Let's Encrypt。"

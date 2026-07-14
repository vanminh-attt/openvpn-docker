# openvpn-docker

OpenVPN server chạy trên Docker — setup nhanh, quản lý client dễ, phù hợp cho homelab và remote access.

Dùng [kylemanna/openvpn](https://github.com/kylemanna/docker-openvpn) làm base — stable, được maintain tốt, không cần cài thêm gì trên host ngoài Docker.

---

## Yêu cầu

- Docker + Docker Compose
- Port 1194/UDP mở trên firewall/router

---

## Setup nhanh

```bash
git clone https://github.com/vanminh-attt/openvpn-docker.git
cd openvpn-docker

# 1. Khởi tạo config (thay vpn.yourdomain.com hoặc IP server)
make init SERVER_URL=vpn.yourdomain.com

# 2. Chạy server
make start

# 3. Tạo client config
make add-client
# → Nhập tên, lưu file .ovpn
```

Import file `.ovpn` vào OpenVPN client (Windows/macOS/Linux/iOS/Android) là xong.

---

## Quản lý client

```bash
# Tạo thêm client
make add-client

# Xem danh sách client
make list-clients

# Thu hồi quyền truy cập
make revoke-client

# Xem logs
make logs
```

---

## Cấu trúc

```
openvpn-docker/
├── docker-compose.yml
├── Makefile
└── data/
    └── openvpn/        # Generated config, PKI (gitignored)
```

---

## Bảo mật

- PKI dùng ECC (elliptic curve) thay RSA mặc định nếu cần: thêm `-C secp384r1` vào `ovpn_genconfig`
- Không expose management interface ra internet
- Rotate certificates định kỳ

---

## Tham khảo

- [kylemanna/docker-openvpn](https://github.com/kylemanna/docker-openvpn)
- [OpenVPN docs](https://openvpn.net/community-resources/)

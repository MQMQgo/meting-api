# Docker 部署说明

这个版本可以直接用 Docker Compose 在 VPS 上部署。默认监听宿主机 `8080` 端口，容器内使用 Apache + PHP 8.3。

## 快速启动

```bash
# 在这个改好的项目目录中执行
cp .env.example .env
docker compose up -d --build
```

启动后访问：

```bash
curl "http://127.0.0.1:8080/?type=song&id=591321"
```

浏览器中也可以打开：

```text
http://服务器IP:8080/
http://服务器IP:8080/?type=url&id=416892104
http://服务器IP:8080/?type=playlist&id=2619366284
```

## 环境变量

复制 `.env.example` 为 `.env` 后按需修改：

```dotenv
METING_PORT=8080
TZ=Asia/Shanghai
METING_API_URI=
METING_TLYRIC=true
METING_CACHE=false
METING_CACHE_TIME=86400
METING_APCU_CACHE=false
METING_AUTH=false
METING_AUTH_SECRET=change-me
```

变量说明：

- `METING_PORT`：宿主机暴露端口，默认 `8080`。
- `METING_API_URI`：外部访问地址。默认留空，应用会按请求自动识别。反向代理改写了域名、协议或路径时再填写，例如 `https://music.example.com/`。
- `METING_TLYRIC`：是否把中文翻译歌词合并进歌词，默认 `true`。
- `METING_CACHE`：是否开启歌单文件缓存，默认 `false`。
- `METING_CACHE_TIME`：歌单文件缓存秒数，默认 `86400`。
- `METING_APCU_CACHE`：是否开启 APCu 短缓存，镜像已安装 APCu，默认 `false`。
- `METING_AUTH`：是否给 `url`、`pic`、`lrc` 接口开启鉴权，默认 `false`。
- `METING_AUTH_SECRET`：鉴权密钥。开启 `METING_AUTH=true` 时务必改成强随机值。

## 反向代理示例

如果 VPS 上用 Nginx 绑定域名，可以让容器只暴露到本机：

```dotenv
METING_PORT=127.0.0.1:8080
METING_API_URI=
```

Nginx 示例：

```nginx
server {
    listen 80;
    server_name music.example.com;

    location / {
        proxy_pass http://127.0.0.1:8080;
        proxy_set_header Host $host;
        proxy_set_header X-Forwarded-Host $host;
        proxy_set_header X-Forwarded-Proto $scheme;
        proxy_set_header X-Real-IP $remote_addr;
        proxy_set_header X-Forwarded-For $proxy_add_x_forwarded_for;
    }
}
```

如果你用 HTTPS，建议让 Nginx、宝塔或 Caddy 负责证书，容器保持 HTTP 即可。

## 更新和重启

```bash
git pull
docker compose up -d --build
```

查看日志：

```bash
docker compose logs -f meting-api
```

停止服务：

```bash
docker compose down
```

如果你开启了文件缓存，缓存目录挂在 Docker volume `meting-cache`，重建容器不会丢。

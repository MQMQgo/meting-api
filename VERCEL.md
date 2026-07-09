# Vercel 部署说明

这个项目是 PHP 应用，Vercel 不使用 Docker Compose 部署。这里通过社区 PHP runtime `vercel-php` 运行，入口是 `api/index.php`，实际请求会转发到原来的根目录 `index.php`。

`api/php.ini` 会在 Vercel 上关闭 deprecated 信息的直接输出，避免 PHP 8.x 的兼容提示提前写入响应体后影响跳转 header。

## 一键导入

在 Vercel 新建项目时选择这个仓库，然后选择 `vercel-deploy` 分支。

导入后不需要填写 Build Command、Output Directory 或 Install Command，保留默认即可。`vercel.json` 会指定 PHP runtime：

```json
{
  "functions": {
    "api/index.php": {
      "runtime": "vercel-php@0.9.0"
    }
  }
}
```

## 命令行部署

```bash
npm i -g vercel
vercel login
vercel
```

生产部署：

```bash
vercel --prod
```

## 环境变量

在 Vercel Project Settings -> Environment Variables 里按需添加：

```dotenv
METING_API_URI=
METING_TLYRIC=true
METING_CACHE=false
METING_CACHE_TIME=86400
METING_APCU_CACHE=false
METING_AUTH=false
METING_AUTH_SECRET=change-me
```

建议：

- `METING_API_URI` 默认留空，让应用按请求地址自动识别。若生成的 `url`、`pic`、`lrc` 地址不符合你的域名，再设置为完整外部访问地址，例如 `https://meting.example.com/`。
- Vercel 的函数文件系统不适合持久化缓存，建议保持 `METING_CACHE=false`。
- APCu 是函数实例内存缓存，冷启动后会丢失；可以开启 `METING_APCU_CACHE=true`，但不要把它当持久缓存。
- 如果开启 `METING_AUTH=true`，务必把 `METING_AUTH_SECRET` 改成强随机值。

## 验证

部署完成后访问：

```text
https://你的项目.vercel.app/
https://你的项目.vercel.app/?type=song&id=591321
https://你的项目.vercel.app/?type=url&id=416892104
```

如果接口返回空内容，通常是上游音乐平台接口限制或歌曲不可用，先换一个歌曲 ID 再测试。

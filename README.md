<p align="center">
<img src="https://user-images.githubusercontent.com/2666735/30651452-58ae6c88-9deb-11e7-9e13-6beae3f6c54c.png" alt="Meting">
</p>

# meting-api

## Descriptions

- 这是基于 [Meting](https://github.com/metowolf/Meting) 创建的 APlayer API
- 灵感源于 [https://api.fczbl.vip/163/](https://api.fczbl.vip/163/)
- 部分参考 [Meting-API](https://github.com/metowolf/Meting-API)

## Build Setup

```bash
# 克隆仓库
$ git clone https://github.com/injahow/meting-api.git

$ cd meting-api

# 安装依赖
$ composer install

# 或者使用中国镜像
$ composer config -g repo.packagist composer https://packagist.phpcomposer.com

$ composer install
```

或者下载打包文件[https://github.com/injahow/meting-api/releases](https://github.com/injahow/meting-api/releases)

或者直接使用 Meting.php

```php
// include __DIR__ . '/vendor/autoload.php';
include __DIR__ . '/src/Meting.php';
```

修改代码参数

```php
<?php
// 设置API路径（可默认）
define('API_URI', env_value('METING_API_URI', api_uri()));
// 设置中文歌词
define('TLYRIC', env_bool('METING_TLYRIC', true));
// 设置歌单文件缓存及时间
define('CACHE', env_bool('METING_CACHE', false));
define('CACHE_TIME', env_int('METING_CACHE_TIME', 86400));
// 设置短期缓存-需要安装apcu
define('APCU_CACHE', env_bool('METING_APCU_CACHE', false) && function_exists('apcu_exists'));
// 设置AUTH密钥-更改'meting-secret'
define('AUTH', env_bool('METING_AUTH', false));
define('AUTH_SECRET', env_value('METING_AUTH_SECRET', 'meting-secret'));

......
```

## Docker 部署

本仓库已补充 Docker 部署文件，适合直接放到 VPS 上运行：

```bash
cp .env.example .env
docker compose up -d --build
```

默认访问地址：

```text
http://服务器IP:8080/
http://服务器IP:8080/?type=song&id=591321
```

端口、缓存、APCu、鉴权密钥等配置都可以在 `.env` 里修改。完整说明见 [DOCKER.md](DOCKER.md)。

## Vercel 部署

本仓库也补充了 Vercel 部署配置。Vercel 不使用 Docker Compose，这里通过 `vercel-php` runtime 运行：

```bash
vercel
```

或者在 Vercel 控制台导入仓库并选择 `vercel-deploy` 分支。完整说明见 [VERCEL.md](VERCEL.md)。

## Demo

API-Demo:

- [https://api.injahow.cn/meting/?type=url&id=416892104](https://api.injahow.cn/meting/?type=url&id=416892104)
- [https://api.injahow.cn/meting/?type=song&id=591321](https://api.injahow.cn/meting/?type=song&id=591321)
- [https://api.injahow.cn/meting/?type=playlist&id=2619366284](https://api.injahow.cn/meting/?type=playlist&id=2619366284)

APlayer-Demo:

- [https://injahow.github.io/meting-api/](https://injahow.github.io/meting-api/)
- [https://injahow.github.io/meting-api/?id=2904749230](https://injahow.github.io/meting-api/?id=2904749230)

## Thanks

- [APlayer](https://github.com/MoePlayer/APlayer)
- [Meting](https://github.com/metowolf/Meting)
- [MetingJS](https://github.com/metowolf/MetingJS)

## Requirement

PHP 5.4+ and BCMath, Curl, OpenSSL extension installed.

## License

[MIT](https://github.com/injahow/meting-api/blob/master/LICENSE) license.

Copyright (c) 2019 injahow

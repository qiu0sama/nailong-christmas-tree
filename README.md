# 奶龙圣诞树 · 3D 互动装置

挂着 64 只麻薯青蛙的 3D 空间装置页 — single-file three.js installation。

在线浏览：**https://qiu0sama.github.io/nailong-christmas-tree/**

![预览](docs/preview.png)

## 这是什么

- 64 只软体麻薯青蛙挂在螺旋树架上，实时软体形变由 three.js 计算
- 拖拽旋转、滚轮缩放、点击青蛙互动
- 左上：数量 / 配色切换；右上：英文圣诞音乐、音效与摄像头手势开关
- 纯静态、无后端、无构建步骤，所有依赖都在 `vendor/`

## 文件说明

| 路径 | 说明 |
| --- | --- |
| `index.html` | 主页面（单文件装置，图片全部内嵌为 data URI） |
| `vendor/three.min.js` | three.js r128 |
| `vendor/confetti.browser.min.js` | canvas-confetti 1.9.3 |
| `vendor/mediapipe/` | MediaPipe Hands 0.4（可选摄像头手势，缺库时自动跳过） |
| `audio/we-wish-you-a-merry-christmas.mp3` | 内置英文圣诞颂歌，公版录音，离线循环播放 |
| `docs/` | 封面与预览图 |
| `.nojekyll` | 关闭 Jekyll 处理，直接按静态文件发布 |

全部外部 CDN 依赖已本地化到 `vendor/`，断网也能渲染，因此可以直接托管在任何静态服务器上。

## 内置音乐

页面已内置英文圣诞颂歌 **We Wish You a Merry Christmas**，音频文件保存在 `audio/`，不依赖外网。

- 点击右上角音符按钮播放 / 暂停，循环播放
- 浏览器禁止网页自动出声，手机端首次进入后需要手动点一下音符
- 右下角「Music Box」按钮也会播放同一首歌，并让挂件随节奏弹动

音频来源：[U.S. Air Force Band of Mid-America](https://commons.wikimedia.org/wiki/File:We_Wish_You_a_Merry_Christmas_(2020)_-_Starlifter_and_Roots_in_Blue_-_United_States_Air_Force_Band_of_Mid-America.mp3)，Public Domain。

## Windows 一键启动

双击 `start.bat`，会自动启动本地服务并打开浏览器。

## 本地预览

```bash
python -m http.server 8123
# 打开 http://127.0.0.1:8123/
```

或直接双击 `index.html`（手势功能需要摄像头权限，`file://` 下受限，建议用上面的方式）。

## 授权

基于 [xjsbx8/mochi-tree](https://github.com/xjsbx8/mochi-tree) 修改（MIT License，见 `LICENSE`）。

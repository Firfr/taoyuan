# 桃源乡

一款文字版田园模拟经营游戏，灵感来自星露谷物语，采用像素 + 中国风视觉设计。

- 原项目地址
  - 官网 https://taoyuan.wenzi.games/
  - GitHub仓库 https://github.com/setube/taoyuan
- 我汉化和构建docker镜像的仓库
  - GitHub仓库 https://github.com/Firfr/taoyuan
  - Gitee仓库 https://gitee.com/firfe/taoyuan
  - DockerHub https://hub.docker.com/r/firfe/taoyuan

## 汉化&修改&镜像制作

如果镜像拉取失败，请B站发私信，或提issues，  
华为云上的镜像仓库默认推送的镜像不是公开的，有可能是我忘记设置公开了。

当前制作镜像版本(或截止更新日期)：2.0.0

首先感谢原作者的开源。  
原项目没有docker镜像，我制作了docker镜像。只有 1.5M 左右。

欢迎关注我B站账号 [秦曱凧](https://space.bilibili.com/17547201) (读作 qín yuē zhēng)  

有需要帮忙部署这个项目的朋友,一杯奶茶,即可程远程帮你部署，需要可联系。  
微信号 `E-0_0-`  
闲鱼搜索用户 `明月人间`  
或者邮箱 `firfe163@163.com`  
如果这个项目有帮到你。欢迎start。也厚颜期待您的打赏。

如有其他问题，请提`issues`，或发送B站私信。

## 镜像

从阿里云或华为云镜像仓库拉取镜像，注意填写镜像标签，镜像仓库中没有`latest`标签

容器内部端口`5179`。

- 国内仓库
  - AMD64镜像
    ```bash
    swr.cn-north-4.myhuaweicloud.com/firfe/taoyuan:2.0.0
    ```
  - ARM64镜像
    ```bash
    swr.cn-north-4.myhuaweicloud.com/firfe/taoyuan:2.0.0-arm64
    ```
- DockerHub仓库
  - AMD64镜像
    ```bash
    firfe/taoyuan:2.0.0
    ```
  - ARM64镜像
    ```bash
    firfe/taoyuan:2.0.0-arm64
    ```

## 部署

### docker run 命令部署

```bash
docker run -d \
--name taoyuan \
--network bridge \
--restart always \
--log-opt max-size=1m \
--log-opt max-file=1 \
-p 5179:5179 \
swr.cn-north-4.myhuaweicloud.com/firfe/taoyuan:2.0.0
```

### compose 文件部署 👍推荐

```yaml
#version: '3'
name: taoyuan
services:
  taoyuan:
    container_name: taoyuan
    image: swr.cn-north-4.myhuaweicloud.com/firfe/taoyuan:2.0.0-arm64
    network_mode: bridge
    restart: always
    logging:
      options:
        max-size: 1m
        max-file: '1'
    ports:
      - 5179:5179
```

### 更多配置

- 指定端口
  - docker run 命令
    - 在命令末尾追加 `-p 端口`
  - compose
    - 添加与 `image` 同级配置 `command: ["-p", "自定义端口"]`

## 效果截图

![游戏画面](图片/游戏画面.jpg)

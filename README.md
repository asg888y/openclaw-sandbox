# OpenClaw Sandbox 独立部署

使用讯飞星火代码模型的OpenClaw沙箱环境。

## 配置信息

| 项目 | 值 |
|------|-----|
| 模型 | xunfei/astron-code-latest |
| API | https://maas-coding-api.cn-huabei-1.xf-yun.com/anthropic |
| Gateway端口 | 18790 |
| 飞书App ID | cli_a97762487cb81bc1 |
| 飞书模式 | 公开模式 (dmPolicy: open) |

## 目录结构

```
~/openclaw-sandbox/
├── config/
│   └── openclaw.json    # 配置文件模板
├── workspace/           # 工作空间
├── sandbox-profile.sb   # Seatbelt沙箱配置
├── start.sh             # 沙箱模式启动
└── start-debug.sh       # 调试模式启动
```

## 启动方式

### 调试模式（推荐）
```bash
~/openclaw-sandbox/start-debug.sh
```

### 沙箱模式
```bash
~/openclaw-sandbox/start.sh
```

## 飞书配置

在飞书开放平台配置：
1. 事件订阅 → 开启
2. 长连接 → 开启 (WebSocket模式)
3. 权限管理 → im:message, im:message:send_as_bot, im:chat
4. 发布版本

## 沙箱限制

- 内存上限: 1GB
- 网络: 仅讯飞API + 飞书域名
- 文件系统: 隔离在 ~/openclaw-sandbox/

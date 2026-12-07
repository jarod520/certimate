# Certimate（Home Assistant 加载项版）

本仓库是 [certimate-go/certimate](https://github.com/certimate-go/certimate) 的 fork，
在上游完整源码的基础上增加了 Home Assistant 加载项（`certimate/` 目录），
并用 GitHub Actions 自动跟随上游 release 构建多架构镜像。

> 上游源码未作任何修改；加载项只在 `certimate/` 目录和 `.github/workflows/` 里。

## 在 Home Assistant 里安装

1. 打开 **设置 → 加载项 → 加载项商店**。
2. 点右上角 **⋮** 菜单 → **仓库**，添加：

   ```
   https://github.com/jarod520/certimate
   ```

3. 关闭对话框，刷新后在商店里找到 **Certimate**，点 **安装**。
4. 安装完成后点 **启动**，再点 **打开 Web 界面**（端口 8090）。

## 跟随上游更新

- 加载项版本号 = 上游 Certimate 版本号（当前 `0.4.39`）。
- 每天自动检查上游 release；有新版本时自动更新版本号、打标签、重新构建镜像，
  Home Assistant 会在加载项页面提示更新。
- 镜像：`ghcr.io/jarod520/certimate:版本号`（`amd64` / `aarch64`）。

## 仓库结构

```
├── certimate/                 # HA 加载项
│   ├── config.yaml            # 加载项配置（版本、端口、架构）
│   ├── Dockerfile             # 从上游 release 源码包构建，不含预编译二进制
│   ├── run.sh                 # 启动脚本（数据目录 /data/pb_data）
│   ├── translations/          # 界面翻译
│   └── README.md              # 加载项说明
├── repository.yaml            # HA 加载项仓库声明
└── .github/workflows/
    ├── build-addon.yml        # 构建多架构镜像并发布 Release
    └── sync-upstream.yml      # 每天检查上游新版本并同步
```

## 说明

- 只构建 `amd64` / `aarch64`（上游 Web UI 的 lightningcss 不支持 armv7）。
- 加载项数据保存在 HA 的 `/data/pb_data`，备份、重装都会保留。
- 本加载项与独立部署的 Certimate 互不干扰，不会动现有的 Certimate 服务。

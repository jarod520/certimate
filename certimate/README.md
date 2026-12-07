# Certimate Add-on for Home Assistant

[Certimate](https://github.com/certimate-go/certimate) 的 Home Assistant 加载项。
开源免费的自托管 SSL 证书管理工具：ACME 申请、部署、续期、监控全流程自动化。

## 安装

1. 在 Home Assistant 里打开 **设置 → 加载项 → 加载项商店**。
2. 点右上角 **⋮** 菜单 → **仓库**，添加仓库地址：

   ```
   https://github.com/jarod520/certimate
   ```

3. 关闭仓库对话框，刷新后在商店里找到 **Certimate**，点 **安装**。
4. 安装完成后点 **启动**，再点 **打开 Web 界面**（端口 8090）。

## 数据

Certimate 的数据保存在加载项的 `/data/pb_data`（由 HA 持久化，卸载重装、备份恢复都会保留）。

## 更新

本加载项的版本跟随上游 Certimate 的 release（当前 `0.4.39`）。
上游发布新版本后，仓库里的自动同步工作流会自动更新版本号并重新构建镜像，
Home Assistant 会在加载项页面提示更新，点一下即可升级。

## 注意

- 本加载项与独立部署的 Certimate 互不干扰，不会动你现有的 Certimate 服务。
- 只构建 `amd64` / `aarch64` 两个架构（上游 Web UI 的 lightningcss 不支持 armv7）。
- 镜像从上游官方 release 的源码包构建，不含任何预编译二进制。

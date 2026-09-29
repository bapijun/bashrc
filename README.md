# .bashrc

Simple and helpful bash settings

### 使用

#### 方式一：一键安装脚本（推荐）

```bash
./setup.sh            # 自动检测系统，安装并备份旧配置
./setup.sh --force    # 覆盖已有配置，不询问
./setup.sh --no-backup
./setup.sh --no-source
./setup.sh --os linux|mac   # 手动指定平台
```

- Linux 环境安装 `linux/.bashrc` -> `~/.bashrc`，`.shells/` -> `~/.shells`
- macOS 环境安装 `mac/.zshrc` -> `~/.zshrc`，`.shells/` -> `~/.shells`
- 安装前会自动备份已存在的配置（`~/.bashrc.bak.<时间戳>` 或 `~/.zshrc.bak.<时间戳>`）
- 注意：请勿把本仓库直接放在 `$HOME/.bashrc` 等与目标文件名冲突的位置（即仓库目录不能叫 `.bashrc`，且不能直接放在家目录下）。`setup.sh` 会检测并提示

#### 方式二：分平台脚本

linux 环境运行 `linux.sh`，mac 环境运行 `mac.sh`

### 依赖

本项目使用了[z.sh](https://github.com/rupa/z)作为跳转方式.
如果出现z跳转无法使用的情况,请自行参考github的issue
目前可能出现的问题有,没有执行权限,使用的bash不兼容

### 鸣谢

这篇[博客](https://zhuanlan.zhihu.com/p/50080614)给我了使用灵感.

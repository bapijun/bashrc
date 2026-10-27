# .bashrc

Simple and helpful bash (Linux) / zsh (macOS) settings.

### 使用

#### 方式一：一键安装脚本（推荐）

```bash
./setup.sh                    # 自动检测系统，安装并备份旧配置
./setup.sh --force            # 覆盖已有配置，不询问
./setup.sh --no-backup
./setup.sh --no-source
./setup.sh --os linux|mac     # 手动指定平台
```

- Linux 环境安装 `linux/.bashrc` -> `~/.bashrc`，`linux/.shells/` -> `~/.shells`
- macOS 环境安装 `mac/.zshrc` -> `~/.zshrc`，`mac/.zshrc.d/` -> `~/.zshrc.d`
- 两个平台使用各自的源目录和安装目标，互不覆盖
- 安装前会自动备份已存在的配置（如 `~/.bashrc.bak.<时间戳>`、`~/.zshrc.bak.<时间戳>`）
- 注意：请勿把本仓库直接放在 `$HOME` 下，也不要让仓库目录与目标文件名冲突（如 `~/.zshrc`、`~/.bashrc` 是目录）。`setup.sh` 会检测并提示

#### 方式二：分平台脚本

- Linux 环境运行 `./linux.sh`（安装 `~/.bashrc` + `~/.shells`）
- macOS 环境运行 `./mac.sh`（安装 `~/.zshrc` + `~/.zshrc.d`）

### 平台说明

- Linux 使用 bash，配置目录为 `~/.shells`
- macOS 使用 zsh（系统默认 shell），配置目录为 `~/.zshrc.d`
- 两套配置语法不同（zsh 的 `setopt`/`precmd`/`%n` 等与 bash 不通用），请勿混用
- macOS 上的 `ls` 是 BSD 版本，使用 `ls -G` 而非 `ls --color=auto`

### 依赖

本项目使用了 [z.sh](https://github.com/rupa/z) 作为跳转方式。
如果出现 z 跳转无法使用的情况，请自行参考 github 的 issue。
目前可能出现的问题有：没有执行权限、使用的 shell 不兼容。

### 鸣谢

这篇[博客](https://zhuanlan.zhihu.com/p/50080614)给我了使用灵感。

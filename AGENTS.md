# AGENTS

## 当前维护范围

这个仓库当前主要维护以下配置：

- `zsh/`
- `config/git/config`
- `config/p10k.zsh`
- `config/ghostty/config`
- `config/looper/config.toml`
- `config/herdr/config.toml`
- `config/karabiner/`
- `config/codex/AGENTS.md`

其他历史配置统一收敛到仓库根目录下的 `deprecated/`，一律视为 **deprecated**：

- 可以保留作参考
- 默认不继续扩展新能力
- 如需继续使用，优先考虑迁移到上述活跃配置的管理方式

当前 `deprecated/` 下主要存放这类历史配置，例如：

- 旧版 shell / editor 配置
- 旧版 bookmarks / hosts / 输入法词库等资料
- 旧版 IDE / VS Code / Chrome 相关备份

## 管理思路

### ghostty

- 仓库内文件：`config/ghostty/config`
- 目标位置：`~/.config/ghostty/config`
- 管理方式：通过 `make ghostty` 创建软链接

### looper

- 仓库内文件：`config/looper/config.toml`
- 目标位置：`~/.looper/config.toml`
- 管理方式：通过 `make looper` 创建软链接

### herdr

- 仓库内文件：`config/herdr/config.toml`
- 目标位置：`~/.config/herdr/config.toml`
- 管理方式：通过 `make herdr` 创建软链接

### Karabiner 与 T3 Code

- 飞书会议可能占用 ⌘⇧M。`config/karabiner/t3-model.json` 仅在 T3 Code 前台将它映射为 ⌃⌥M。
- 在需要配置的每台 T3 主机上运行 `make karabiner`，只补齐 T3 的 ⌃⌥M 绑定，保留原键和 `!terminalFocus` 条件。此步骤只读取和更新当前用户的 T3 配置，远端主机无需安装 Karabiner。
- 多环境时，聊天所在的主机和提供快捷键的主机可能不同。在 Settings → Keybindings 里切换 Environment scope，逐一确认各环境及 All environments 的 Model Picker: Toggle 都列出两组键，再从聊天输入框实测 ⌃⌥M。
- 确认能打开模型菜单后，只在连接实体键盘且安装了 Karabiner 的 Mac 上运行 `make karabiner-enable`，再用实体键盘验证 ⌘⇧M。若失效，运行 `make karabiner-disable`，仅移除当前配置中的同名规则。完全撤销时再删除本次添加的 T3 绑定。
- 两个应用会自行写入配置，因此按需合并，不链接整个文件。修改键位时同步更新 `apply.py` 和规则，保持规则 description 不变以便覆盖。

### codex

- 仓库内文件：`config/codex/AGENTS.md`
- 目标位置：`~/.codex/AGENTS.md`
- 管理方式：通过 `make codex` 创建软链接

### p10k

- 仓库内文件：`config/p10k.zsh`
- 目标位置：`~/.p10k.zsh`
- 管理方式：通过 `make p10k` 创建软链接

### 提示词生成器

- `config/codex/AGENTS.md` 由 `config/prompt/prompt-generator.py` 根据 `config/prompt/prompt-generator.toml` 和 `config/prompt/parts/*.md` 生成。
- 修改公共提示词片段、Let It Crash / Fast Fail、或目标文件的片段组合/启停时，必须改 `config/prompt/parts/*.md` 或 `prompt-generator.toml`，再运行 `make codex` / `make prompt`。
- 不要只手改生成目标；生成目标的内容应由 `parts` 和 TOML 维护。

### gitconfig

- 仓库内文件：`config/git/config`
- 目标位置：`~/.gitconfig`
- 管理方式：通过 `make gitconfig` 创建软链接

### zsh

- 仓库内目录：`zsh/`
- 约定：把可复用的 zsh 配置拆成多个 `*.zsh` 文件
- `zsh/__all__.zsh` 负责自动加载同目录下其他 `*.zsh` 文件
- 新增 zsh 配置时，优先放入 `zsh/`，避免继续堆到单个大文件里

## 推荐原则

1. 当前活跃配置优先使用“仓库内保存 + 家目录软链接”的方式管理。
2. 目录约定：`zsh` 保持独立目录；其他活跃配置统一收敛到 `config/` 下。
3. 对 deprecated 配置，除非明确要求，否则不要继续加功能。
4. 新发现的历史遗留配置，默认继续收敛到 `deprecated/` 下，而不是散落在仓库根目录。

## 使用方式

- `make ghostty`
- `make looper`
- `make herdr`
- `make codex`
- `make p10k`
- `make gitconfig`
- `make karabiner`（单独运行）
- `make`：处理上述软链接配置

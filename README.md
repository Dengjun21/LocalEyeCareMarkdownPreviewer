**简体中文（当前）** | [English](README.en.md)

# EyeCare Markdown Previewer

一个专为**长时间阅读 AI 生成的 Markdown 长文**设计的**护眼桌面阅读器**。单文件 HTML + 本地 `vendor/` 依赖，**100% 离线运行、零构建、零联网请求**，双击即可在现代浏览器中使用。

![HTML5](https://img.shields.io/badge/HTML5-Single%20File-e34f26?logo=html5&logoColor=white)
![Offline](https://img.shields.io/badge/Offline-100%25%20Local-2ea043)
![Build](https://img.shields.io/badge/Build-Not%20Required-blue)
![Platform](https://img.shields.io/badge/Platform-Windows%20%7C%20macOS%20%7C%20Linux-5b5b5b)

---

## 目录

- [为什么做这个](#为什么做这个)
- [功能特性](#功能特性)
- [快速开始](#快速开始)
- [快捷键与鼠标手势](#快捷键与鼠标手势)
- [目录结构](#目录结构)
- [自定义与二次开发](#自定义与二次开发)
- [使用须知与常见问题](#使用须知与常见问题)
- [第三方依赖](#第三方依赖)

---

## 为什么做这个

直接拿浏览器或普通编辑器看 AI 输出的长篇 Markdown（技术方案、论文总结、代码解析、大表格），常常会遇到：

- 白底刺眼、行长过宽、字距拥挤，看半小时眼睛就酸；
- 宽表格横向滚动困难，往下滑几屏就忘了每一列是什么意思；
- 想专注看内容，却总被打断，又缺乏科学的喝水与 20-20-20 护眼提醒；
- 在线工具需要把文档上传到云端，隐私没保障，断网就不能用。

**EyeCare Markdown Previewer** 把「护眼光照 + 人体工学排版 + 科学喝水/护眼提醒 + 长表格阅读优化 + AI 阅读辅助」全部装进一个离线 HTML 文件里，所有数据只留在你自己的电脑上。

---

## 功能特性

### 1. 护眼光照与 5 套主题

- **5 套护眼配色**：`Warm Sepia`（暖纸棕，默认）、`Solarized Cream`（米黄）、`Sage Green`（鼠尾草绿）、`Soft Dark`（柔黑）、`Midnight Blue`（午夜蓝，Mermaid 图表自动切换暗色主题）。
- **蓝光暖色滤镜**：顶栏滑块实时调节琥珀色暖光覆盖层强度。
- **Backlight 复杂环境光稳定器**：
  - 4 种一键环境预设：`Indoor Balanced`（室内均衡）、`Window Glare`（窗边眩光）、`Office Light`（办公室灯光）、`Dark Room Bias`（暗室背光）；
  - 独立调节感知亮度（35%–100%）与对比度柔化（75%–115%）；
  - `Ambient Bias Halo` 屏幕环境光晕缓冲、`Matte Paper Diffuser` 哑光纸纹防眩光开关。

### 2. 人体工学排版与专注辅助（Reading Setup）

- **4 种阅读字体**：Inter（现代无衬线）、Lora（书籍衬线）、Atkinson Hyperlegible（低视力/易读性优化）、JetBrains Mono（等宽），全部使用本地字体文件。
- **精细排版参数**：字号（13–24px）、行高（1.35–2.3）、栏宽滑块 + 一键 `65ch` 黄金行长（附每行字符数估算）、`Anti-Crowding` 抗拥挤字距。
- **视线追踪辅助**：
  - `Reading Focus Ruler` 阅读聚焦尺（跟随鼠标高度，高度与透明度可调）；
  - `Paragraph Spotlight` 段落聚光（高亮光标所在段落，即使鼠标停在页边空白处也生效）；
  - `Bionic Reading Pace` 仿生阅读加粗引导；
  - `Virtual Page Landmarks` 虚拟分页地标（可按 `#` / `##` / `###` 标题插入空间分隔，帮助大脑定位章节）。
- **无级缩放**：`Ctrl + 滚轮` 以鼠标位置为中心缩放（60%–220%），也支持顶栏 `+` / `-` / `Reset`。

### 3. 喝水与护眼：「待办提醒」和「每日统计」双轨独立

既保留原有的小时级提醒待办，又新增每日饮水量与护眼时长统计，两者互不干扰：

- **科学提醒排程**（按本地时钟、按时段去重）：
  - 喝水（少量多次）：每天 `10:00`、`11:00`、`14:00`、`15:00`、`16:00`、`17:00`（工作时段 9–18 点内，避开午休 12–13 点与 18 点下班点），每次建议 150–200 ml；
  - 护眼（20-20-20 法则）：`09:20–11:40` 与 `13:20–17:40` 内每 20 分钟一次（跳过 09:00 与 13:00 整点边界），提醒远眺约 6 米（20 英尺）并完整眨眼 20 秒。
- **右侧待办卡片**：
  - 未完成的提醒自动叠放累积，右上角角标显示剩余次数，**跨天不会自动清空**；
  - **点击卡片**：完成 1 次最早待办，并同步按默认值记入今日统计；
  - **点击卡片上的 `×`**：一次性清空该类全部待办，**不额外计入统计**。
- **每日统计面板**（点击顶栏 `0ml · 0s` 统计按钮或右侧统计坞打开）：
  - 进度条展示今日饮水量 / 目标、护眼休息秒数 / 目标，自动提示「还差多少 ml（约几杯）」；
  - **手动打卡**：`+ 喝一杯`（默认 200 ml）、`+ 护眼打卡`（默认 20 秒）只记账、**不扣减待办提醒**；支持 `-1 杯` / `-1 次` 撤销最近一次；
  - **明细管理**：今日每条打卡记录带时间戳，可单独删除某一条（不影响待办）；
  - **历史参考**：近 7 天喝水量与护眼时长对比表及日均参考，历史数据保留最近 **30 天**；
  - **可配置默认值与目标**：每杯 ml（默认 200，范围 50–1000）、每日饮水目标（默认 2000 ml）、单次护眼秒数（默认 20s）、每日护眼目标（默认 300s）；
  - **每日自动重置**：每天 0 点自动清零「当日统计」重新开始累计，**绝不清空未完成的待办提醒**。

### 4. Eye Spa 护眼放松空间

全屏沉浸式森林湖泊视差景观 + 自然音效与提示音，内置 5 种护眼训练模式：

1. `3D Depth-Focus` — 注视翡翠光球在深隧中缩放，远近交替调焦放松睫状肌（坐姿即可，无需窗边远眺）；
2. `Close-Eyes Chime Spa` — 闭眼聆听柔和提示音引导吸气与呼气放松眼睑，20 秒双音提示完成（零视觉负担）；
3. `Squeeze-Blink & Roll` — 挤眼促进睑板腺油脂分泌 + 眼球转动（缓解干眼刺痛）；
4. `Figure-8 Stretch` — 8 字形眼球追踪拉伸；
5. `Desk Palming` — 搓热掌心捂眼遮光放松。

在 Eye Spa 中累计停留满 5 秒后关闭，**实际休息秒数会自动计入今日护眼统计**。

### 5. 右键环形快捷工具盘（Radial Menu）

在阅读区右键即可唤出圆形扇区工具盘，默认集成 8 个高频工具：

`Top`（回顶部） · `Water`（喝水打卡，带待办角标） · `Mark`（标记位置） · `Index`（目录展开/固定） · `Bottom`（到底部） · `Find`（文内查找） · `Back`（跳回标记，未标记时置灰） · `Eye Spa`

支持两种顺手的手势：

- **快速点一下右键**：工具盘停在光标处，随后用左键点击想要的扇区；
- **按住右键拖动**：移动鼠标实时高亮扇区，松开右键立即执行（拖回中心圆内或盘外松开则取消）。

关闭方式：点击中心 `×`、点击盘外任意处、滚动页面或按 `Esc`。

### 6. 目录 Index（悬停即现，移开收起）

- 鼠标移到左上角 `Index` 按钮（或折叠侧边区域）即**自动展开目录浮层**，鼠标移开**自动收起**，不挤占阅读宽度；
- 点击 `Index` 按钮可**固定/取消固定**目录侧边栏，固定后可通过分隔条调整编辑区宽度；
- 内置目录搜索框（`Jump to section...`），支持按关键词快速跳转章节；
- 滚动时自动高亮当前章节（Scroll Spy），角标实时显示标题数量，支持 CJK 中文标题锚点。

### 7. 长表格阅读优化（表头吸顶 + 列管理）

- **表头吸顶（Sticky Header）**：纵向滚动长表格时，表头悬浮固定在阅读区顶部跟随显示；横向滚动表格时表头同步平移；滚动到表格末尾时表头自然向上让位，不会遮挡下一节内容；列宽、换行、缩放实时同步。吸顶浮层独立于正文 DOM，不污染导出与打印内容。
- **列显示管理**：点击表头 `×` 快速隐藏某列，或通过 `Columns (n)` 面板用标签芯片随时勾选恢复；至少保留 1 列可见。
- **拖拽调宽**：直接拖动单元格之间的竖向边框调整列宽。
- **`Wrap: On/Off`**：一键切换「单元格自动换行」与「单行不换行横向滚动」，宽表数据表也能轻松看全。
- **`Copy Table`**：一键将当前**可见列**复制为制表符分隔文本（TSV），可直接粘贴进 Excel / 飞书 / 腾讯文档。
- **`Reset`**：一键恢复所有隐藏列与默认列宽。

### 8. 划词工具栏、高亮与 AI 笔记（Notes）

选中正文任意文字，自动弹出划词工具条：

- **朗读**：朗读选中的词句；
- **聚焦（Focus）**：聚光当前选中段落、压暗其余内容（`Esc` 清除）；
- **高亮（Highlight）**：添加持久化彩色标记（刷新后保留，点击高亮处可移除）；
- **复制（Copy）**：复制选中文字；
- **记笔记（Note）**：将选中摘录收入右侧 `Notes` 面板并附加自己的批注。

`Notes` 面板集中管理所有摘录与想法，点击 `Export Notes`（或面板导出按钮）可导出为**适合直接发给 AI Agent 的 Markdown 文件**（`eyecare-reading-notes.md`），方便让 AI 针对你的疑问二次解答。整篇替换文档时笔记会自动清理并提示，避免串文档混淆。

### 9. AI 阅读流与多媒体渲染

- **`Paste & Immerse` 一键剪贴板沉浸阅读**：读取剪贴板里的 AI Markdown → 替换当前文档 → 自动进入全屏沉浸模式（若浏览器拦截后台剪贴板权限，会弹出 `Ctrl + V` 兜底粘贴框）。
- **多种导入方式**：点击 `Open` 选择本地 `.md` / `.markdown` / `.txt` 文件，或直接把文件**拖进窗口**。
- **双栏编辑器**：左侧 Markdown 源码实时编辑、右侧即时渲染，分隔条可拖拽调宽；点击 `Editor` 隐藏源码栏纯享阅读。
- **沉浸模式（Immersion）**：`Ctrl + 右键` 或点击 `Immersion` 一键隐藏顶栏与多余 UI，底部提供悬浮控制条（缩放、回顶部、护眼休息、退出等）。
- **临时阅读锚点（Mark / Back）**：`Alt + M` 在当前位置插旗标记，去查别的章节后按 `Alt + B` 一键跳回，浮动胶囊随时可返回。
- **文内查找（`Ctrl + F`）**：支持上一个/下一个结果跳转、命中高亮计数，不依赖浏览器原生查找（沉浸模式下也能用）。
- **Clean-Speech 语音朗读（Listen）**：基于系统 `speechSynthesis` 语音引擎，过滤 Markdown 标记符号朗读纯净文本；支持选择系统音色、语速（0.7–2x）与音调、跳过代码块（可选语音提示）、自动滚动跟随朗读段落；底部悬浮播放条提供上一段 / 播放暂停 / 下一段 / 停止重置、当前句预览与段落计数，支持一键切换 Driving HUD，也可以直接点击正文任意段落跳转朗读位置。
- **Driving HUD 免提驾驶看板**：超大字体与超大触控按钮的行车朗读界面，解放双眼。
- **富文本渲染**：
  - **Mermaid 图表**：流程图、时序图、甘特图等离线渲染，支持一键全屏放大查看、深浅色主题自适应；
  - **代码块**：Highlight.js 语法高亮、行号显示、一键复制代码，以及**变量交互追踪**（鼠标悬停代码变量高亮所有同名出现位置，点击固定追踪并在头部显示 `Pinned: 变量名 ×次数`）；
  - **KaTeX 数学公式**：支持 `$...$` 行内公式与 `$$...$$` 块级公式（含中文混合排版兼容），块级公式右上角一键复制 LaTeX 源码。

### 10. 导出与本地持久化

- **导出格式**：
  - `Download .md`：导出当前 Markdown 源码；
  - `Export HTML`：导出带内联排版样式的独立 HTML 文档；
  - `Print / Save PDF`：调用浏览器打印另存为 PDF（已适配 `@media print`，自动隐藏工具栏、悬浮按钮、吸顶表头浮层与右键菜单）；
  - `Export Notes`：导出摘录与批注 Markdown。
- **本地自动保存**：文档内容、主题与排版设置、喝水/护眼统计与待办、笔记、高亮、阅读位置设置等均保存在浏览器 `localStorage`（键名 `eyecare_md_state_v2`），刷新或重启浏览器自动恢复，全程不经过任何服务器。

---

## 快速开始

### 环境要求

- 一台安装有现代桌面浏览器的电脑（推荐 **Microsoft Edge** 或 **Google Chrome** 最新版；Windows 下已针对 Chromium 右键事件时序做专门适配）。
- **不需要** Node.js、npm、Python 或任何本地服务器。

### 方式一：下载 ZIP（最简单）

1. 打开仓库页面，点击右上角绿色 **`Code`** → **`Download ZIP`**。
2. 解压到任意文件夹，**保持 `app.html` 和 `vendor/` 文件夹在同一目录下**。
3. 双击 `app.html`，用 Edge 或 Chrome 打开即可离线使用。

### 方式二：Git 克隆

```bash
git clone https://github.com/Dengjun21/LocalEyeCareMarkdownPreviewer.git
cd LocalEyeCareMarkdownPreviewer
```

然后用浏览器直接打开 `app.html`（Windows 下也可以执行 `start app.html`）：

```bash
# Windows (Git Bash / CMD / PowerShell)
start app.html

# macOS
open app.html

# Linux
xdg-open app.html
```

> **重要**：`vendor/` 目录包含全部本地 JS、CSS 和字体文件，是离线运行的必要条件。单独把 `app.html` 复制到没有 `vendor/` 的目录会导致样式和渲染库失效。请连同 `vendor/` 一起拷贝，或使用 ZIP 完整解压。

---

## 快捷键与鼠标手势

| 操作 | 功能 |
| --- | --- |
| 预览区 **右键单击** | 唤出环形快捷工具盘（随后左键点选扇区） |
| 预览区 **按住右键拖动后松开** | 滑动瞄准扇区并立即执行；拖回圆心或盘外松开取消 |
| **`Ctrl + 右键`**（`Cmd + 右键`） | 进入 / 退出沉浸模式（Immersion） |
| **`Shift + 右键`** | 保留浏览器原生右键菜单（普通输入框内右键同样保留原生菜单） |
| **`Ctrl + 滚轮`**（`Cmd + 滚轮`） | 以鼠标所在位置为中心放大 / 缩小预览（60%–220%） |
| **`Alt + M`** | Mark：在当前阅读位置设置临时锚点 |
| **`Alt + B`** | Back：跳回 Mark 标记的阅读位置 |
| **`Ctrl + F`**（`Cmd + F`） | 打开文内查找栏（光标在源码编辑器内时保留编辑器自身行为） |
| **`Enter` / `Space`**（聚焦提醒卡片时） | 完成 1 次对应待办提醒并计入统计 |
| **`Esc`** | 关闭右键工具盘 / 统计面板 → 关闭查找栏、笔记面板、聚焦模式、浮层 → 退出沉浸模式（逐级响应，不会误退） |

---

## 目录结构

```text
LocalEyeCareMarkdownPreviewer/
├── app.html                          # 主程序：单文件包含全部 HTML / CSS / JS 逻辑与内联样式
├── localize-vendor.ps1               # 可选工具：把 HTML 中的已知 CDN 链接替换回本地 vendor/ 路径
├── vendor/                           # 离线依赖目录（必需，勿删）
│   ├── tailwind.min.js               # Tailwind CSS 运行时
│   ├── lucide.min.js                 # Lucide SVG 图标库
│   ├── marked.min.js                 # Markdown 解析器
│   ├── mermaid.min.js                # Mermaid 图表渲染引擎
│   ├── highlight.min.js              # Highlight.js 代码高亮核心
│   ├── highlight-github.min.css      # 浅色代码高亮主题
│   ├── highlight-github-dark.min.css # 深色代码高亮主题
│   ├── katex.min.js                  # KaTeX 数学公式渲染核心
│   ├── katex.min.css                 # KaTeX 公式样式
│   ├── google-fonts.css              # 本地化 Google Fonts 样式声明
│   └── fonts/                        # 本地字体文件（woff2 / woff / ttf）
├── .gitignore                        # 忽略 *.bak 备份与系统垃圾文件
├── README.md                         # 简体中文说明文档（仓库首页默认展示，本文件）
└── README.en.md                      # English README（点击顶部链接一键切换）
```

---

## 自定义与二次开发

### 给右键工具盘添加新工具

右键工具盘由 `app.html` 中的 **`RADIAL_MENU_ITEMS`** 数组统一驱动。只需在数组里新增一项配置，扇区数量和角度就会**自动均分**，无需手写 SVG 角度：

```js
{
    id: 'my-tool',               // 唯一 ID
    label: 'MyTool',             // 扇区文字（也可传 () => string 动态函数）
    icon: 'sparkles',            // 本地 Lucide 图标名
    hint: '点击执行我的自定义工具', // 底部提示条文字（支持字符串或函数）
    // badge: () => 3,           // 可选：右上角角标内容（返回空/0 则不显示）
    // dimmed: () => false,      // 可选：是否置灰禁用态（例如无标记时的 Back）
    run: () => {
        // 在这里写点击后要执行的逻辑
        previewScrollContainer.scrollTo({ top: 0, behavior: 'smooth' });
    }
}
```

也可以在浏览器控制台动态扩展（调试或临时加工具很方便）：

```js
EyeCareRadialMenu.items.push({
    id: 'hello',
    label: 'Hello',
    icon: 'star',
    hint: '自定义测试工具',
    run: () => alert('Hello from radial menu!')
});
EyeCareRadialMenu.rebuild();
```

`window.EyeCareRadialMenu` 暴露了 `items`、`open(x, y)`、`close()`、`rebuild()` 四个接口。

### 用 `localize-vendor.ps1` 重新本地化 CDN 链接

如果你在修改 HTML 时加入了新的 CDN 链接（目前脚本支持 Tailwind、Lucide、marked、Mermaid、Highlight.js、KaTeX、Google Fonts），可以用随附的 PowerShell 脚本一键替换为本地 `vendor/` 相对路径。脚本是**幂等**的，重复执行不会产生多余修改：

```powershell
# 1. 干跑预览：只打印会替换哪些 URL，不修改文件
.\localize-vendor.ps1 -DryRun

# 2. 正式替换当前目录下所有 HTML（排除 vendor/），首次写入前自动生成 .bak 备份
.\localize-vendor.ps1

# 3. 只处理指定文件（或指定其他目录，加 -Recurse 递归子目录）
.\localize-vendor.ps1 -Path ".\app.html"
```

如需支持新的依赖：把对应库文件下载放进 `vendor/`（字体放 `vendor/fonts/`），并在脚本顶部的 `$Mappings` 表中仿照现有条目添加 `Pattern`（正则）与 `Replacement`（用 `{{VENDOR}}` 占位）即可。脚本会在结束时检测是否仍有未处理的已知 CDN 残留并以非零退出码告警。

### 内置调试报告 `__ecDebug()`

遇到显示或交互异常时，在页面按 `F12` 打开浏览器控制台，输入并执行：

```js
__ecDebug()
```

会在控制台输出一份 JSON 诊断报告，涵盖阅读尺、笔记与高亮数量、划词工具栏、沉浸模式按钮、DOM 节点完整性和最近捕获的脚本错误（`window.__ecErrors`），方便排查问题或粘贴到 Issue 中反馈。

---

## 使用须知与常见问题

1. **导出的 HTML 样式路径**
   `Export HTML` 导出的文件通过相对路径 `vendor/katex.min.css` 与 `vendor/highlight-github.min.css` 引用公式与代码高亮样式。若把导出的 HTML 移到其他目录单独打开，建议将它放到与 `vendor/` 同级的目录中查看；若需要完全自包含、随处可发的文档，推荐使用 `Print / Save PDF`。

2. **数据存在哪里？换浏览器会同步吗？**
   所有状态保存在当前浏览器的 `localStorage` 中，按来源隔离：`file://` 直接双击打开与 `http://localhost` 访问的存储互不相通，不同浏览器之间也不共享。**清理浏览器缓存/站点数据会清空本地记录**，重要文档和笔记请养成导出备份的习惯。

3. **语音朗读没有声音或只有英文嗓音？**
   `Listen` 调用的是操作系统/浏览器内置的语音合成引擎（Web Speech API），本身完全离线。可用音色取决于系统已安装的 TTS 语音包（例如 Windows 自带的 Microsoft 语音）。可在 `Listen` 右侧齿轮菜单的 `Voice` 下拉框中手动选择中文语音包。

4. **电脑休眠后错过了整点提醒会疯狂弹窗吗？**
   不会。提醒按固定时段槽位（`slotKey`）去重，每个排程时段最多生成 1 条待办，错过的时段不会堆积出几十条重复提醒；你可以随时在 Reading Setup 中取消勾选 `Water Break` / `Eye Rest` 关闭对应提醒。

5. **GitHub 上的文件名为什么不是 `index.html`？**
   主入口文件名固定为简洁的 `app.html`，克隆或下载后双击即可运行。如果开启了 GitHub Pages，开启后直接访问 `https://<你的用户名>.github.io/LocalEyeCareMarkdownPreviewer/app.html` 即可在线使用（因为所有依赖都在同仓库的 `vendor/` 下）；若希望根路径 `/` 直接打开，自行复制一份 `index.html` 即可。

---

## 第三方依赖

所有第三方库均已内置于 `vendor/` 目录，仅用于本地离线运行，版权归各自作者所有并遵循其各自的开源许可证：

- [Tailwind CSS](https://tailwindcss.com/) — 原子化 CSS 框架
- [Lucide](https://lucide.dev/) — 开源图标库
- [marked](https://marked.js.org/) — Markdown 编译器
- [Mermaid](https://mermaid.js.org/) — 图表绘制引擎
- [Highlight.js](https://highlightjs.org/) — 代码语法高亮
- [KaTeX](https://katex.org/) — 快速 LaTeX 数学公式渲染
- 字体：Inter、Lora、Atkinson Hyperlegible、JetBrains Mono（Google Fonts，SIL Open Font License）及 KaTeX Fonts

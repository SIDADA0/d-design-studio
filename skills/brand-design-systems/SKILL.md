---
name: brand-design-systems
version: 1.0.0
description: Brand-grade UI design systems. 68 offline DESIGN.md brand templates (merged from design-md: Stripe, Vercel, Apple, Tesla, Notion, Linear...) plus the Open Design workspace (nexu-io/open-design, 151 design systems, templates, plugins). Use when the user wants UI in a specific brand style or mentions DESIGN.md.
name_en: Brand Design Systems
name_zh: 品牌设计系统
description_en: 68 offline brand DESIGN.md templates + Open Design workspace guidance; generate pixel-faithful brand-style UI.
description_zh: 68 个大厂品牌 DESIGN.md 离线模板（原 design-md 技能并入）+ Open Design 设计工作站（151 设计系统/模板/插件）；让页面像素级还原指定品牌风格。
user-invocable: true
argument-hint: Brand name or style description + page to build
argument-hint-en: Brand name or style description + page to build
argument-hint-zh: 品牌名或风格描述 + 要做的页面
---

# 品牌设计系统 · design-md + Open Design

两个来源合并：
1. **design-md**（原独立技能，68 个品牌模板全文打包）：DESIGN.md 是纯 Markdown 设计系统文档（Google Stitch 提出），AI 读取后生成风格一致 UI，零配置。
2. **Open Design**（已核验真实）：`https://github.com/nexu-io/open-design`（Apache-2.0，约 113k stars）——协作式 AI 设计工作站，151 个品牌设计系统包、设计模板（原型/deck/图像/视频）、277+ 插件；本地优先、BYOK。

## 路径 A：离线品牌模板（默认，最快）

模板在 `references/design-md/brands/<brand>.md`（如 stripe.md、vercel.md、linear.app.md）；完整目录 [brand-catalog.md](references/design-md/brand-catalog.md)，格式说明 [design-md-format.md](references/design-md/design-md-format.md)（9 大章节：视觉基调/色板/字体/组件/布局/层级/Do's & Don'ts/响应式/Agent Prompt Guide）。

流程：
1. **理解需求**：明确品牌→直接取模板；描述风格→按目录推荐 2–3 个选项让用户选；模糊→问场景偏好。
   风格速配：暗色科技→AI/开发工具类；温暖圆角→Airbnb/Notion/Cal；高端电影感→Apple/Tesla/Ferrari；数据密集→Sentry/PostHog/Kraken；支付金融→Stripe/Coinbase/Revolut；极简黑白→Vercel/SpaceX/Uber。
2. **安装 DESIGN.md**：读内置模板写入用户项目根目录 `DESIGN.md`。已存在则告知会覆盖、确认后写。内置不可用时降级 `curl -o DESIGN.md "https://cdn.jsdelivr.net/npm/getdesign@latest/templates/<brand>.md"` 或 `npx getdesign@latest add <brand>`。
3. **读取并应用**：严格按 DESIGN.md 的精确 HEX、字体族/字号层级、组件样式（圆角/阴影/hover）、间距网格、Do's & Don'ts 生成 UI。**禁止编造 token；禁止同项目装多品牌；未经要求不改已安装内容。**
4. **生成自包含 HTML**：单文件、内联 style/script，字体走 Google Fonts CDN 且设 fallback；存工作区输出目录。
5. **展示**：告知路径 + 3–5 句设计亮点（引具体色值/字体/布局特征），引导浏览器打开看完整效果；有浏览器工具就截图。不用受限预览块代替真实浏览器。
6. 英文版 DESIGN.md 装好后主动问是否汉化（章节标题英中保留、技术值不动）。

## 路径 B：Open Design 工作站（要协作/模板库/多表面时）

- 桌面应用：从 `https://open-design.ai` 或上游 Releases 下载（macOS Apple Silicon 有原生包；直连 GitHub 超时走 gh-proxy 镜像）。
- 无 UI 用法：`od mcp install <agent>` 接入编码代理；**macOS 注意 `/usr/bin/od` 是系统八进制转储命令会遮蔽 od，桌面版用户用应用内 Settings → MCP server 的绝对路径片段**。
- 资产库按需稀疏拉取：

```bash
git clone --depth 1 --filter=blob:none --sparse https://gh-proxy.com/https://github.com/nexu-io/open-design.git
cd open-design && git sparse-checkout set design-systems design-templates
```

- 每次渲染以激活包的 DESIGN.md 为品牌契约；自有品牌放一个 DESIGN.md 进 `design-systems/<brand>/` 即可被识别。
- 导出：HTML 单文件 / PDF / PPTX / ZIP / Markdown / MP4（HyperFrames）。

## 规则

- 推荐品牌至少给 2–3 个选项带风格描述；用户点名品牌则直接用。
- 品牌 logo 用官方正版素材，禁止 AI 近似绘制。
- 与 anti-slop-design 的分工：这里管「像某个品牌」，那边管「不像 AI 做的」；可叠加使用。
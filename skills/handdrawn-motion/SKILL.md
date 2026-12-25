---
name: handdrawn-motion
version: 1.0.0
description: Hand-drawn art written as code via anidoodle (alexgreensh/anidoodle) - 32 illustration styles, drawing timelapses, loops, launch films, code-composed music, interactive web art, deterministic renders. Use for hand-drawn illustrations, doodle loops, animated stickers, or code-drawn films.
name_en: Hand-drawn Motion (anidoodle)
name_zh: 手绘动效
description_en: Hand-drawn illustrations, loops and films written as code with anidoodle; 32 styles, deterministic rendering, code-composed scores.
description_zh: anidoodle 手绘代码绘画：32 种手绘风格的插画、循环动画、绘制过程片、发布视频与代码配乐；同一源码逐像素可复现。
user-invocable: true
argument-hint: Subject + style + format (still / loop / film)
argument-hint-en: Subject + style + format (still / loop / film)
argument-hint-zh: 主题 + 风格 + 形式（静图/循环/短片）
---

# 手绘动效 · anidoodle

上游仓库（已核验真实）：`https://github.com/alexgreensh/anidoodle`（Apache-2.0，约 3.3k stars）。
核心能力：每一笔都是函数——插画、绘制延时片、循环 GIF/透明贴纸、交互网页艺术、产品发布片，32 种手绘风格（水彩、圆珠笔、木刻浮世绘、Risograph、像素、剪纸拼贴、刺绣、黑板粉笔等），配乐由代码按 21 种音乐语汇作曲。同一源码在任何机器渲染结果一致。

## 安装（按需，首次使用时执行）

引擎体积较大，不随套件打包。本机直连 GitHub 会超时，一律走 gh-proxy 镜像：

```bash
mkdir -p ~/QwenWorkCN/Tools && cd ~/QwenWorkCN/Tools
git clone --depth 1 --filter=blob:none --sparse https://gh-proxy.com/https://github.com/alexgreensh/anidoodle.git
cd anidoodle && git sparse-checkout set skills/anidoodle
```

安装后**先读 `skills/anidoodle/SKILL.md`**，按其工作流执行（风格配方在 `engine/src/canvas-core/`，方法论在 storytelling/realism/styles/determinism 等文档）。

依赖：Node ≥ 20；静图需 `npx playwright-core install chromium`；任何动起来的输出还需 ffmpeg。可选真实乐器音色包 373MB——下载前必须先征得用户同意。

## 快速用法（以仓库 README 为准）

```bash
node <anidoodle>/engine/tools/scaffold.mjs ~/art --still hero --film intro --format 9x16 --duration 60
cd ~/art && npm install && npx playwright-core install chromium
node tools/still.mjs  hero  --out out/hero.png --scale 2   # 静图，可印刷尺寸
node tools/render.mjs intro --out out/intro.gif            # 循环；也可 .mp4 带配乐 / .webm 透明
node tools/emit.mjs   intro --out out/intro.html           # 单文件离线 HTML
node tools/gate.mjs   hero                                 # 确定性/契约/静默帧检查
```

## 风格选择建议

- 严肃讲解/报告：Chalkboard、Cyanotype blueprint、Ballpoint
- 品牌亲和/故事：Pencil & watercolour、Storybook、Mid-century gouache
- 社媒循环/贴纸：Flat vector、Marker comic、Pixel art、Rubber-hose
- 高级质感：Single-line engraving、Sumi-e、Woodcut / ukiyo-e、Risograph
- 用户给参考图：借其笔触/边缘/色板/纸感风格画新主题，不复制原图

## 规则

1. 先出一张静图确认风格，再批量/做动画（working-method：先证风格再直通）。
2. 交付前跑 `gate.mjs` 与 `verify-export.mjs`，不轻信生成成功提示。
3. 一个品牌固定一种风格（同一只手），系列图用种子列表派生。
4. 输出文件存工作区输出目录并走文件交付；禁止用 AI 图像模型仿制官方 logo。
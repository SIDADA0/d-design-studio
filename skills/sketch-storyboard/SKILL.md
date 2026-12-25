---
name: sketch-storyboard
version: 1.0.0
description: Hand-drawn style whiteboard diagrams, flowcharts, wireframes and storyboards with Excalidraw (excalidraw/excalidraw). Generate .excalidraw JSON or convert Mermaid, render to PNG/SVG via the official CLI.
name_en: Sketch Storyboard (Excalidraw)
name_zh: 手绘分镜
description_en: Hand-drawn whiteboard diagrams, flowcharts and storyboards via Excalidraw JSON / Mermaid conversion and the official CLI renderer.
description_zh: Excalidraw 手绘风白板：分镜、流程图、架构图、线框图；生成 .excalidraw JSON 或 Mermaid 转换，官方 CLI 渲染 PNG/SVG。
user-invocable: true
argument-hint: Diagram content or storyboard scenes
argument-hint-en: Diagram content or storyboard scenes
argument-hint-zh: 图的内容或分镜场景描述
---

# 手绘分镜 · Excalidraw

上游仓库（已核验真实）：`https://github.com/excalidraw/excalidraw`（MIT，约 138k stars）。
手绘风虚拟白板：形状/箭头/文字都是素描质感，开放格式 `.excalidraw` JSON，支持 Mermaid 转换、PNG/SVG 导出。官网 `https://excalidraw.com`（免费、离线 PWA、本地自动保存）。

## 三条路径（按需求选）

### A. 代码生成 .excalidraw JSON → CLI 渲染（Agent 默认）

1. 直接写 `.excalidraw` 文件：顶层 `{"type":"excalidraw","version":2,"source":"https://excalidraw.com","elements":[...],"appState":{"viewBackgroundColor":"#ffffff"},"files":{}}`。
2. 常用元素类型：`rectangle` / `ellipse` / `diamond` / `arrow` / `line` / `text` / `freedraw`。关键字段：`x,y,width,height`、`strokeColor`、`backgroundColor`、`fillStyle`（hachure/cross-hatch/solid）、`strokeWidth`、`strokeStyle`（solid/dashed/dotted）、`roughness`（0 平滑 / 1 手绘 / 2 粗犷）、`opacity`、`seed`；text 元素加 `text,fontSize,fontFamily,textAlign`；arrow 加 `points` 与 `startBinding/endBinding`（绑定后箭头跟随形状）。
3. 渲染：`npx @excalidraw/cli render drawing.excalidraw --out drawing.png`（免费、无需账号；也可导出 SVG）。
4. 渲染后必须目检成图：文字溢出、箭头错位、元素重叠都要修 JSON 后重渲。

### B. Mermaid → Excalidraw（流程图/时序图最快）

```bash
npx @excalidraw/cli mermaid flow.mmd --out flow.excalidraw
npx @excalidraw/cli render flow.excalidraw --out flow.png
```

先把内容写成 Mermaid（flowchart/sequence），转成可继续编辑的手绘风元素。

### C. 浏览器协作（用户要自己改/多人共创）

打开 `https://excalidraw.com`，把生成的 `.excalidraw` 文件拖入即可继续编辑；需要实时协作/分享链接时用官网房间。嵌入自有应用用 `@excalidraw/excalidraw` React 组件（npm）。

## 分镜工作流

1. 每格一个 frame（矩形边框 + 场景描述 text + 简笔主体），横向排列，格下标注镜号/时长/动作。
2. 手绘感来自 `roughness:1` + hachure 填充 + 手写字体；配色克制（黑主线 + 1 个强调色）。
3. 交付 `.excalidraw` 源文件 + PNG 各一份，存工作区输出目录并走文件交付。

## 规则

- 不编造 CLI 参数；参数有疑问先 `npx @excalidraw/cli --help` 核对。
- 中文文字选手写风可用字体时注意 fallback；渲染后逐字检查。
- 与 `sketch-storyboard` 无关的精细 UI 设计走 anti-slop-design / brand-design-systems。
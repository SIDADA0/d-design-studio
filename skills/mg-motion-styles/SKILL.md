---
name: mg-motion-styles
version: 1.0.0
description: 15 motion-design styles from Vincentwei1021/mg-styles-15, each with a complete prompt, style notes and source. Make 10s MG films by writing code (SVG/Canvas/WebGL/Three.js), render via headless Chrome + ffmpeg. Full prompts bundled in references/.
name_en: MG Motion Styles (15)
name_zh: MG动效风格
description_en: 15 MG motion-design styles with full bundled prompts; code-rendered 10s films with synthesized soundtracks, review rubric included.
description_zh: 15 种 MG 动效风格完整提示词（已随套件打包）：逐帧手绘、等距2.5D、扁平矢量、线条艺术、3D渲染、形状 morph、贴纸讲解、赛博 HUD、拼贴剪纸、极光玻璃、包豪斯、合成波 VHS、像素、液态、综艺花字；代码出片+合成配乐。
user-invocable: true
argument-hint: Style + your story/brand/copy
argument-hint-en: Style + your story/brand/copy
argument-hint-zh: 风格 + 你的故事/品牌/文案
---

# MG 动效风格 · mg-styles-15

上游仓库（已核验真实）：`https://github.com/Vincentwei1021/mg-styles-15`（MIT，约 5k stars）。
15 种风格各一支 10 秒成片，全部由 AI 写代码生成（画面：SVG/Canvas/WebGL/Three.js，3D 风格用 Blender；声音：audio.py 合成配乐与音效）。**15 个完整提示词 + 新风格模板 + 评审 rubric 已打包在本技能 `references/` 内，离线可用。**

## 工作流

1. **选风格**：列出 `references/prompts/` 下 15 个提示词文件，按用户需求匹配（文件名与风格对应见文件内容；不要凭编号猜）。
2. **整段发送提示词**：取对应文件完整 prompt 块执行。改成自己的内容时**只替换 Creative seed**（故事、品牌名、文案、颜色、画幅/时长）；**Signature features 必须保留**——那是风格辨识度的来源。
3. **出片**：画面是一个网页，对任意时间 t 渲染帧（`window.renderAt(t)`）；无头 Chrome 逐帧截图，ffmpeg 合成画面与音轨。
4. **评审迭代**：用 `references/rubric.md` 让另一轮评审打分，回贴意见再修一轮（原片都经过 make→review→revise 两轮）。
5. **写新风格**：按 `references/template.md` 四段结构（output spec / technical route / creative seed / signature features）。

## 渲染管线（按需拉取上游 harness）

提示词可独立使用；要复用官方渲染器与音频库时：

```bash
mkdir -p ~/QwenWorkCN/Tools && cd ~/QwenWorkCN/Tools
git clone --depth 1 --filter=blob:none --sparse https://gh-proxy.com/https://github.com/Vincentwei1021/mg-styles-15.git
cd mg-styles-15 && git sparse-checkout set harness lib/audio assets
npm install && pip install -r requirements.txt
python3 demos/<style>/audio.py        # 音轨（demos 需另行 sparse add）
node harness/render.mjs demos/<style> # 逐帧渲染 → out/video.mp4
```

依赖：Node ≥ 22.12、Chrome（非默认路径设 `MG_CHROME`）、ffmpeg、Python ≥ 3.11；3D 风格另需 Blender。字体文件不在仓库内（许可各异），缺字体时回退系统字体会与原片字形有差异——如实告知用户。

## 规则

- 同一提示词每次出片不同，单轮达不到原片完成度是常态；交付前至少一轮 rubric 评审。
- 素材只用可商用许可（CC0/OFL 等）；提示词已含此要求。
- 成片与中间帧存工作区输出目录，交付走文件卡片；不轻信渲染成功提示，抽帧目检。
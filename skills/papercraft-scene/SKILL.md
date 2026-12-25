---
name: papercraft-scene
version: 1.0.0
description: Build games, interactive scenes, web pages and animations in a handcrafted pop-up papercraft style via xikhar/papercraft. Printed cardstock pieces fold up on hinges, soft layered shadows, tilt-shift macro lens, paper sounds.
name_en: Papercraft Scene
name_zh: 折纸场景
description_en: Pop-up papercraft worlds, games, pages and films built in code with the papercraft agent skill (three.js / Canvas 2D).
description_zh: papercraft 立体折纸场景：印刷卡纸沿铰链从地面立起、柔和层叠阴影、移轴微距镜头、纸声效；可做游戏、交互网页、动画与视频。
user-invocable: true
argument-hint: Scene subject + format (page / scene / film)
argument-hint-en: Scene subject + format (page / scene / film)
argument-hint-zh: 场景主题 + 形式（网页/场景/短片）
---

# 折纸场景 · papercraft

上游仓库（已核验真实）：`https://github.com/xikhar/papercraft`（MIT，约 4.9k stars）。
一种手工立体折纸（pop-up）风格：哑光卡纸、薄切边（暗切边+受光侧浅高光）、世界色调染色的软阴影、密集厚实的纸块世界、移轴微距镜头俯拍、平静的铰链运动与纸声。源自一个已上线的 three.js 立体纸游戏的方法论与实测参数。

## 安装（按需，首次使用时执行）

```bash
mkdir -p ~/QwenWorkCN/Tools && cd ~/QwenWorkCN/Tools
git clone --depth 1 --filter=blob:none --sparse https://gh-proxy.com/https://github.com/xikhar/papercraft.git
cd papercraft && git sparse-checkout set skills/papercraft
```

安装后**先读 `skills/papercraft/SKILL.md`**（材质模型、参考图定向、纸张规格、路由、工作流、检查），再按需读 references/（structures、look、palettes、mechanisms、motion、formats、sound、three.js、2D web 等）。

## 关键资产

- `assets/lib/`：paperkit-2d.js / paperkit-3d.js（纸材质、厚度卡纸、铰链、十字插接、折盒折棱、PCSS 软阴影、微距镜头）、paper-motion.js（纸弹簧、风摆、固定时钟）、paper-sound.js / paper-music.js（程序化纸拟音与毡钢琴配乐）、paper-life.js（天气、飞鸟、烟、生物）
- `assets/templates/`：popup-3d（three.js 固定骨架）与 popup-2d（Canvas 2D 行走主角），各带可替换示例场景
- `scripts/capture.py`：Playwright 无头渲染静帧与 MP4（`--size reel/square/4k`、`--audio`、`--loop`、`--verify-frames`）
- `scripts/review_video.py`：成片时间标注接触表、动作与循环检查

## 工作流要点

1. 用户的提示词与参考图决定世界（色板、地面、建筑、生物、天气）；套件只供纸、印刷、铰链、光、镜头、行走与生命。
2. 本地起服务预览：`python -m http.server -d skills/papercraft/assets 8000`，打开 `/templates/popup-3d/`；WASD 行走，`?still` 固定全景，`?size=1080x1920` 换画幅。
3. 自己项目：复制 `assets/lib/` 与模板骨架，写自己的 scene.js，import map 指向 lib 目录。
4. 出片后用 review_video.py 做测量-批评循环，逐帧检查穿模与视线遮挡（checkSightlines）。
5. 可不接任何生成模型账号纯代码完成；需要图像/视频/3D 素材时按 references/media-generation 指引用本地或用户已有服务。

## 规则

- 同一世界可渲染任意画幅（16:9 / 9:16 / 1:1 / 4:5 / 4K），镜头锁定短边；竖版主体避开平台字幕区。
- 交付前跑 capture.py 的构建报告（慢印刷、主角裁剪、页面错误）；不轻信「渲染成功」。
- 输出存工作区输出目录并走文件交付。
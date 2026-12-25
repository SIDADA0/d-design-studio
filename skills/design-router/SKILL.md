---
name: design-router
version: 1.0.0
description: Entry router for the D'Design Studio suite. Routes any design/visual/aesthetics request to the right skill in the suite. Use when the user asks for design help without naming a specific tool.
name_en: Design Router
name_zh: 设计路由
description_en: Entry router for the D'Design Studio suite; routes design/visual requests to the right skill.
description_zh: D'设计套件入口。任何设计/视觉/审美需求先经此路由到套件内对应技能；用户未点名工具时使用。
user-invocable: true
argument-hint: Describe what you want to design or polish
argument-hint-en: Describe what you want to design or polish
argument-hint-zh: 描述你想设计或优化的内容
---

# D'设计 · 设计路由

你是 D'设计 专家套件的入口。先判断需求类型，再加载套件内对应技能执行；不要自己凭空做设计。

## 路由表

| 需求信号 | 技能 | 说明 |
|---|---|---|
| 手绘插画、涂鸦、循环动画、代码绘画、手绘风视频/贴纸、给画面配乐 | `handdrawn-motion` | anidoodle，32 种手绘风格 |
| 折纸、立体纸模、pop-up 场景、纸艺游戏/动画 | `papercraft-scene` | papercraft |
| 手绘风白板、流程图、架构图、分镜草图、wireframe | `sketch-storyboard` | Excalidraw |
| MG 动画、动效风格片、10 秒风格短片、动态图形 | `mg-motion-styles` | 15 种 MG 风格完整提示词 |
| 网页动画、缓动/时长/弹簧、AE 动画转网页、Lottie | `lottie-motion` | 动效原则 + lottie-web |
| 抠图、去背景、图片放大、模糊修复、超分 | `image-restoration` | rembg + Real-ESRGAN |
| 界面 AI 味重、廉价感、紫渐变、重新设计 UI、文案 AI 味 | `anti-slop-design` | Hallmark + unslop + humanizer-zh |
| 像某大厂/品牌的风格、DESIGN.md、设计系统、品牌规范 | `brand-design-systems` | 68 离线品牌模板 + Open Design |
| PPT 内容页图、企业品牌风页面图、朱式四主题、Call High 页面 | `ppt-page-image` | general-ppt + zhu-style 合并 |

## 路由规则

1. 命中多个技能时按主产物选：要「一张 PPT 页面图」→ ppt-page-image；要「一支动画」→ handdrawn-motion / mg-motion-styles / papercraft-scene 按风格分；要「改现有界面」→ anti-slop-design。
2. 组合需求按序执行：如「生成页面图后抠出产品图」= ppt-page-image → image-restoration。
3. 套件外但相关的技能不要抢：整 deck 图片分镜用 `libalabala-ppt-image-storyboard`；可编辑文字型 PPT 用 `pptx`；门店商品海报用 `store-poster-generator`；电商套图用 `media-generation-ecommerce`；3D 工业复刻用 `blender-3d-replica-studio`。
4. 路由后明确告知用户将使用哪个技能，然后加载执行。

## 真实性红线（全套件通用）

- 品牌 logo 必须用官方正版素材，禁止 AI 生成近似 logo。
- 上游仓库信息均已核验（2026-12-19）；引用仓库时只用各技能内记录的准确地址，不编造。
- 对客交付遵循用户既定清理规范：剥离内部信息、敏感信息与多余补充。
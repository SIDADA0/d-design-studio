---
name: ppt-page-image
version: 1.0.0
description: Premium PPT content-page image generator, merged from general-ppt (any company's brand color, auto research + PIL sampling) and zhu-style-ppt (four fixed themes - dark purple-black, light business, lavender scene, light-blue DingTalk scene). Fixed 2752x1536, no title in image, top 15% blank for PPT text box.
name_en: PPT Page Image
name_zh: PPT页面图
description_en: Premium 2752x1536 PPT content-page images; brand-custom mode (general-ppt) + four Zhu-style themes, merged with all locked prompt segments preserved verbatim.
description_zh: 高级感 PPT 内容页图（2752×1536）：品牌定制模式（原 general-ppt，企业调研+PIL取色）+ 朱式四主题（原 zhu-style-ppt：深色/浅色/淡紫/淡蓝）；全部锁定 Prompt 段原文保留。
user-invocable: true
argument-hint: Company name or theme + page content / screenshot
argument-hint-en: Company name or theme + page content / screenshot
argument-hint-zh: 企业名或主题 + 页面内容描述/截图
---

# PPT 页面图 · general-ppt + zhu-style 合并

两个同类技能（同为 2752×1536 内容页图生成器）合并为双模式，**原文全文保留、锁定 Prompt 段一字未改**：

| 模式 | 参考文档 | 适用 |
|---|---|---|
| 品牌定制（general） | [references/general-ppt.md](references/general-ppt.md) | 任意企业：输入企业名→品牌调研→PIL 采样取色→品牌Token表→一企一面 |
| 朱式四主题（zhu） | [references/zhu-style-ppt.md](references/zhu-style-ppt.md) | 深色科技（Call High）/ 浅色商务 / 淡紫实景 / 淡蓝钉钉蓝实景 |

## 模式选择

1. 用户点名「General-PPT / 按企业品牌色 / 给XX公司做品牌风」→ general 模式，读 general-ppt.md 全文照做（Step 0 品牌调研取色必做，封面样张确认后锁定 Token 表）。
2. 用户点名「朱式 / 深色 / 浅色 / 淡紫 / 淡蓝 / 钉钉蓝风」→ zhu 模式对应主题；未指明风格必须先问四选一（问法见 zhu-style-ppt.md Step 1.5）。
3. 都没点名：要给「某企业」定制→general；要现成高级感主题→zhu 并问风格。
4. 两种输入：模式A 纯文字描述；模式B 截图+描述（先提取内容与布局，正文完整保留，只换视觉风格，原图作 image-to-image 参考）。

## 共同铁律（两模式通用，违反即返工）

1. **固定 Prompt 段逐字复制**：BACKGROUND / DECORATIVE / MOOD 段从对应参考文档原文复制（token 替换后），不改写不简化。唯一动态处：general / 淡紫 / 淡蓝的 `{{CONTENT-MATCHED SCENE}}` 实景主体必须随当页内容精准替换，严禁全篇复用同一背景。
2. **标题不入图**：顶部 15% 留白，Prompt 不描述任何标题；交付时标题纯文字单独输出（`📌 标题文字：<标题>`）。
3. **尺寸固定 2752×1536**，不可更改。
4. **中文正文完整**出现在 Prompt 中；生成后逐字校验。
5. **装饰极淡**（3–5% 幽灵形状）、禁四角直角装饰；negative 约束按各参考文档的 negative_prompt 清单执行。
6. 实景去饱和、高调、低对比 + 罩色，绝不喧宾夺主。
7. 企业 logo 不入生成 Prompt：需要时用官方 PNG 经 HTML 覆盖层 + headless Chrome 合成；无官方素材不放。
8. 文件命名与交付按各参考文档 Step 3；成品存工作区输出目录并走文件交付。

## 本环境调用适配

参考文档中的 `generate_image(..., size="2752*1536", extra_parameters={"thinking_mode": True})` 是原环境写法。本环境用会话可用的图像生成能力等价执行：
- 尺寸按自定义宽高 2752x1536 传入（16 的倍数、16:9，符合自定义尺寸规则）。
- 原 negative_prompt 清单并入提示词末尾的排除约束段，逐条保留语义。
- 模式B 把原图作为参考图传入（edit/参考图模式）。
- 原「thinking_mode」意图是保障复杂布局质量：用可用的最高质量档，并在生成后目检布局。

## 边界

- 整 deck 图片分镜（多页叙事+基准校准）→ `libalabala-ppt-image-storyboard`；可编辑文字型 PPT → `pptx`。
- 已有专属风格客户（如番茄鲜果风）继续用其专用技能，本技能不覆盖。
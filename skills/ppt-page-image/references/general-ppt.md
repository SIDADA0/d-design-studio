---
name: general-ppt
description: General-PPT 企业通用高级感PPT内容页图片生成器。仅输入企业名称，自动调研该企业的品牌主色、行业与视觉气质，PIL采样精确品牌色值，生成融合该企业品牌特色的高级感PPT内容页图（明亮浅色渐变底+高调实景+白色毛玻璃卡片+品牌主色强调，2752×1536，顶部15%留白作标题区）。当用户提到 General-PPT、企业定制PPT图、按企业/品牌色生成PPT内容页、给某公司做品牌风PPT页面图时使用。
version: 1.0.0
---

# General-PPT · 企业通用高级感 PPT 内容页图片生成技能

## 功能定位

仅输入**一个企业名称**，即可生成融合该企业品牌特色、可直接贴入PPT的高级感内容页图片。

本风格是"番茄鲜果风"（一颗大品牌视觉）的企业通用化版本：保留其**明亮浅色渐变背景 + 铺满高调实景照片 + 白色毛玻璃卡片**的高级感骨架，把固定的番茄红替换为**目标企业的品牌主色**，把农业实景替换为**该企业所属行业的真实场景**——一企一面，每家企业都能得到专属的品牌高级感内容页。

**输入**：
- 必填：企业名称（如"牧原食品""三一重工"）
- 可选：页面内容描述（模式A）或现有PPT截图（模式B）

**两种生成模式**：
- **模式A（纯Prompt）**：用户给出文字描述的页面内容 → 直接生成对应PPT页面图片
- **模式B（截图+Prompt）**：用户上传现有PPT截图+描述 → 重新渲染为品牌鲜映风

---

## 总体流程（必须按序执行）

```
Step 0 品牌调研与取色（新企业必做，一次即可）
  ↓ 产出《品牌Token表》 + 1张封面样张 → 用户确认色感
Step 1 判定输入模式（A / B）
  ↓
Step 2 逐页生成（固定Prompt段逐字复用 + 每页替换实景主体）
  ↓
Step 3 交付（图片 + 标题文字单独输出）
```

> 若用户在同一会话中直接给出品牌色值或VI资料，跳过采样，直接采用用户给定值建立Token表。

---

## Step 0：品牌调研与取色（核心步骤，新企业必做）

### 0.1 品牌调研
1. WebSearch + ImageSearch 了解企业：全称、所属行业/赛道、主营产品、品牌slogan、官方主色印象
2. 下载 1–2 张品牌色表达明确的官方图片（官方logo、产品主视觉、官网截图）到本地
3. 用户已提供品牌资料（VI手册、官方色值、截图）时，优先采用用户资料

### 0.2 PIL采样精确品牌色（严禁凭印象猜色）
对官方图片逐像素采样提取品牌主色：

```python
from PIL import Image
im = Image.open("logo.png").convert("RGB")
px = im.load()
# 在品牌主体区域取样（logo色块/产品主色），避开白底与抗锯齿边缘像素
samples = [px[x, y] for (x, y) in subject_region]
# 取中位色/最高频色作为品牌主色 P
```

- 采样结果需与企业官方视觉印象核对；偏差明显（取到阴影/高光）时重选取样区域
- 多色品牌：取第一主色作强调色，辅助色仅作点缀
- 官方图片实在取不到时，退而使用官网/公开资料声明的官方色值，仍不可得才允许取行业代表色并明确告知用户

### 0.3 推导《品牌Token表》
由采样主色 `P` 机械推导全套色板（不凭感觉微调）：

| Token | 推导规则 | 用途 |
|-------|----------|------|
| BRAND_PRIMARY `P` | 采样品牌主色 | 核心字体/强调/标签/数字 |
| BRAND_DEEP | `P` 加深12–18% | 次强调、金徽底色、深色场景主文字 |
| BRAND_BRIGHT | `P` 提亮15–25% | 箭头渐变尾、高光 |
| CARD_BORDER | `P` 混85%白 | 卡片淡边框、分隔线 |
| BG_TOP | `P` 混92–94%白 | 背景渐变左上 |
| BG_BOTTOM | `P` 混96–97%白 | 背景渐变右下 |
| VEIL | rgba(P, 0.18–0.25) | 实景罩色 |
| TEXT_DARK / TEXT_GRAY | #2D2D2D / #555555 | 正文 / 辅助文字 |
| GOLD | #FFD700 | 荣誉/认证徽章（仅点缀） |
| POSITIVE | #22B573（品牌主色为绿系时改 BRAND_DEEP 或金） | 正向收益/增长 |

> 可读性保护：若 `P` 明度过高（白字放上对比不足），标签底与强调字改用 BRAND_DEEP。

同时建立**行业实景库**：按企业主营场景列 5–8 组高调实景关键词（见下表），供每页取用。

### 0.4 封面样张确认
先用Token表生成**1张封面样张**给用户过目确认色感（用户可要求调色）；确认后才进入批量页面生成。Token表一经确认即锁定，后续各页必须完全一致。

### 行业 → 实景映射表（通用默认，企业实际业务优先）

| 行业 | 推荐实景主体 |
|------|--------------|
| 农业/食品 | 农田 / 温室 / 采摘 / 厨房食材 |
| 制造/工业 | 智能工厂 / 机械臂 / 数控机床 / 质检线 |
| 科技/互联网 | 现代办公 / 数据中心 / 研发团队 |
| 医疗/健康 | 实验室 / 洁净车间 / 医疗设备 |
| 金融 | 城市天际线 / 写字楼 / 服务大厅 |
| 物流/供应链 | 冷链车队 / 仓储 / 港口 / 分拣线 |
| 能源/化工 | 光伏板 / 风机 / 炼化装置 |
| 教育 | 校园 / 教室 / 图书馆 |
| 零售/消费 | 门店 / 货架陈列 / 新品场景 |
| 地产/建筑 | 楼宇 / 工地 / 园区 |
| 汽车 | 整车产线 / 试验场 / 新车场景 |
| 服务/咨询 | 会议讨论 / 商务握手 / 白板共创 |

---

## 风格规范（品牌鲜映风 · 通用基调）

- 明亮浅色渐变背景（品牌色淡色调）+ 高调实景（随当页主题精准匹配）
- **品牌主色作为核心字体色、强调色、标签色**
- 白色毛玻璃卡片，清新明亮，零压迫感
- **禁止**：深色背景、霓虹发光、赛博朋克、工业重色调；禁止使用《品牌Token表》之外的强调色

### 视觉元素规范
- **卡片**：白色毛玻璃磨砂质感，CARD_BORDER 淡边框 + 轻柔外发光 rgba(P,0.15)；常用「大圆角外框+内嵌近白小内容盒(#FFFFFF)」嵌套结构
- **实景背景（灵魂特色）**：铺满整页的去饱和高调实景照片，**画面主体必须与本页具体内容/场景精准匹配**（取自行业实景库），叠加 VEIL 罩色，明亮通透仅作沉浸底图，绝不压暗或与前景争抢；**严禁全篇套用同一张背景或使用与当页主题无关的画面**
- **标签/按钮**：圆角矩形，BRAND_PRIMARY 背景+白色文字，轻微外发光 rgba(P,0.4)
- **图标**：BRAND_PRIMARY 线性图标，置于白底圆角方形徽章内
- **数字/数据**：BRAND_PRIMARY 粗体突出（图表用品牌色渐变），正向数字可用 POSITIVE 色
- **金色徽章**：圆形，#FFD700 金边，BRAND_DEEP 底，白色文字，用于品质认证/荣誉
- **箭头/连接**：BRAND_PRIMARY → BRAND_BRIGHT 渐变，可用大号立体 chevron 或流程连接线
- **流光粒子**：底部/边缘流动的白色粒子尘，暗示活力与数字化流动感
- **HUD 元素**：右上/边角可放半透明白色环形仪表、看板卡片（CARD_BORDER 描边）

---

## ⚠️ 版式背景一致性铁律（核心约束）

> **《品牌Token表》确认后，每一张生成的图片必须严格使用下方固定Prompt段（token已替换为本企业实际色值），逐字复制粘贴，不允许任何改写、简化、替换或省略。唯一例外：`{{CONTENT-MATCHED SCENE}}` 实景主体一处必须随当页内容替换。**

### 【品牌鲜映风】固定背景段（⭐仅实景主体一处随内容替换）

```
BACKGROUND: Soft luminous gradient in the brand's pale tint, from {{BG_TOP}} (top-left) through a soft mid tone to {{BG_BOTTOM}} (bottom-right), evoking a bright, airy daylight atmosphere. A full-bleed, desaturated, HIGH-KEY photographic scene THAT FULLY MATCHES THE SLIDE TOPIC — {{CONTENT-MATCHED SCENE: replace with a real-world scene precisely fitting THIS page's specific subject and the company's industry}} — fills the canvas background, tinted with a soft wash {{VEIL}} and kept bright and airy so white frosted-glass cards stay perfectly readable on top. The photo NEVER competes with the foreground content. Graceful flowing soft white light ribbons with fine glowing white particle dust drift subtly across the lower edge, suggesting freshness and vitality. Extremely faint thin organic trace lines in a pale tint of the brand color run subtly across the upper background area only. No dark background, no black, no star fields, no dark nebula clouds, no heavy industrial tones.

DECORATIVE: Frosted-glass translucent white cards (rgba(255,255,255,0.88)) with soft brand-tinted borders ({{CARD_BORDER}}) and gentle outer glow rgba({{P}},0.15), often using a large rounded outer frame containing nested near-white inner content boxes (#FFFFFF). Brand-primary ({{P}}) rounded-rectangle label badges with white text for key tags and emphasis markers. Line-style icons in brand-primary ({{P}}) sit inside small white rounded-square badges. Data numbers and key metrics use brand-primary ({{P}}) bold weight; positive/gain figures may use {{POSITIVE}}. Gold circular badge (#FFD700 border, deep-brand background {{BRAND_DEEP}}, white text) for quality certifications. Thin soft separator lines in {{CARD_BORDER}}, used sparingly and only where they aid the layout. Any floating geometric shapes, circles or particle dust must be EXTREMELY faint — barely-perceptible ghost shapes at 3-5% opacity in a pale brand tint, blending almost entirely into the gradient so they are hardly noticeable and NEVER compete with the content. The content-relevant photographic backdrop must stay high-key, low-contrast and atmospheric. Decorations must stay minimal, low-contrast and unobtrusive; the text content is always the clear visual focus. NO large, bright or high-contrast decorative shapes, NO corner bracket marks, NO L-shaped corner decorations, NO right-angle accent marks at any corner.
```

### 【品牌鲜映风】固定结尾段（每次必须逐字附加）

```
MOOD: Fresh, luminous, natural, vibrant yet professional. White frosted-glass surfaces float over a high-key, brand-tinted, page-specific real-world photographic backdrop with soft white particle drifts and the company's brand primary color ({{P}}) as the dominant accent and typography color. Like a premium keynote of {{COMPANY}} — airy, clean, high visual impact, zero clutter. Real-world freshness meets elegant modern brand design.
```

---

## ⚠️ 标题处理规则（核心约束）

> **图片内不写任何标题文字。顶部留出约15%高度的空白区域，供用户在PPT中自行添加文本框写标题。**

1. Prompt中**不得描述任何 TITLE / 标题 / 页面标题**相关内容
2. 图片内容主体从顶部15%以下开始排布
3. 交付时，将标题以**纯文字**形式单独输出（`📌 标题文字：<标题>`），供用户复制到PPT文本框

---

## 操作流程

### Step 1：判断输入模式
- 用户**仅提供文字描述** → 进入**模式A**
- 用户**提供截图（或截图路径）+ 文字描述** → 进入**模式B**

### Step 2A（模式A）：纯Prompt生成

**页面类型与布局参考**：

| 内容类型 | 推荐布局 |
|----------|----------|
| 对比/Before-After | 双列对比 + CARD_BORDER 分隔线 + 大型品牌色渐变箭头 |
| 时间轴/路线图 | 竖向时间轴 + 阶段卡片 + 品牌色节点 |
| 三大能力/特性 | 三卡片横排 + 品牌色图标 + 淡色边框 |
| 数据/统计 | KPI卡片 + 引用卡片 + 场景网格 |
| 核心观点/金句 | 大字引用块 + 品牌色强调词 + 背景视觉元素 |
| 封底/结语 | 中心品牌元素 + 核心金句 + 品牌色承诺条 |
| 品牌/产品展示 | 产品主视觉居右 + 左侧文字区 + 品牌色标签 |

#### 完整 Prompt 结构（模式A）

```
A visually stunning, ultra-premium {{COMPANY}} brand-style PowerPoint slide content page with {{BRAND_HUE_DESC}} aesthetic. 16:9 widescreen. NO title text anywhere in the image. Leave the top 15% of the canvas completely empty as a blank title area for the user to add text later in PowerPoint.

BACKGROUND: [逐字使用固定背景段，{{CONTENT-MATCHED SCENE}} 替换为与当页主题匹配的实景描述]

DECORATIVE: [逐字使用固定装饰段]

[此处插入：根据用户内容定制的布局与文字描述，内容主体从顶部15%以下开始排布]

⭐ CRITICAL COLOR RULE — BRAND PRIMARY {{P}} IS THE DOMINANT ACCENT AND TYPOGRAPHY COLOR:
- All key labels, section titles, emphasis words, and key metrics MUST use brand primary {{P}} — bold, crisp, and vibrant against the white card backgrounds.
- All label/tag badges: {{P}} background with white #FFFFFF text, rounded corners, light outer glow rgba({{P}},0.4).
- All icon graphics: {{P}} line-style icons inside white rounded-square badges.
- All data numbers and KPI figures: {{P}} bold weight, large and prominent.
- Arrows and connectors: brand gradient {{P}} → {{BRAND_BRIGHT}}.
- Body text on white cards: #2D2D2D dark gray, clearly readable.
- Secondary/descriptive text: #555555 medium gray.
- Gold accent (#FFD700) used sparingly for quality badges and premium markers only.
- {{POSITIVE}} used for positive outcomes, gains, or growth indicators only.
- OVERALL BRIGHTNESS PRINCIPLE: The layout must feel FRESH, CRISP and LUMINOUS — brand-color labels and titles should POP vividly against white card surfaces, creating strong contrast and a premium brand feel.

MOOD: [逐字使用固定结尾段]
```

**调用参数（模式A）**：
```python
generate_image(
    prompt=<按上方结构拼接好的完整prompt>,
    negative_prompt="watermark, distortion, low quality, dark background, black background, excessive neon glow, cyberpunk, dark sci-fi, cartoon style, amateur, pixelated, blurry, corner brackets, right angle marks, L-shaped corner decorations, title text at top, prominent background shapes, large decorative diamonds, high-contrast decorative shapes, distracting background circles, busy background patterns, decorations competing with content, oversaturated photo background, photo overpowering foreground content, dark heavy photo, background scene unrelated to topic, same repeated background, colors clashing with the brand palette, gloomy atmosphere",
    size="2752*1536",
    artifact_name="<企业简称>-<内容主题>-general-ppt.png",
    extra_parameters={"thinking_mode": True}
)
```

### Step 2B（模式B）：截图+Prompt生成

1. **提取内容**：若截图文字不清晰，先用 `understand_media` 提取文字内容和结构；若内容已明确，直接进入下一步
2. **解析布局**：理解原图的页面结构（分区、图表类型、文字要点等）
3. **构建Prompt**：按模式A结构拼接，在内容区详细描述原图布局与所有中文文字（不含标题）

**关键原则**：
- 所有原始中文**正文内容**必须完整保留，不可遗漏
- **原图标题不写入图片**，顶部留白，标题单独文字输出
- 只改变视觉风格，不改变内容逻辑
- 传入原图路径作为 `image_urls` 参考（image-to-image模式）
- BACKGROUND + DECORATIVE + MOOD 三段同样必须逐字使用

**调用参数（模式B）**：同模式A，另加 `image_urls=[<原图本地路径或URL>]`。

### Step 3：交付

1. 展示生成的图片，告知保存路径及所用品牌Token表
2. **单独输出标题文字**（格式：`📌 标题文字：<标题内容>`）
3. 简述设计亮点（3–5条）
4. 询问是否需要调整

### 可选：企业logo上页
AI直接绘制的企业logo/标准字极易出错。需要展示logo时，用官方logo PNG 通过 HTML覆盖层 + Chrome headless 合成到页面右上角，不要写入生成Prompt；无官方logo素材时不放logo。

---

## 注意事项

1. **先取色后生成**：新企业必须先完成Step 0；品牌主色必须来自官方素材PIL采样或用户给定，**禁止凭印象猜色**
2. **色板会话内锁定**：《品牌Token表》确认后所有页面共用同一套色值；用户要求改色时更新Token表并重新生成
3. **固定段逐字**：BACKGROUND、DECORATIVE、MOOD（token替换后）每次逐字复制；唯一动态处为 `{{CONTENT-MATCHED SCENE}}`，且必须与当页内容精准匹配
4. **品牌主色是核心字体色（最高优先级）**：关键标签、section title、强调词、数字/KPI、标签背景、图标、箭头均用 `P`；这是本风格高级感的核心，不可妥协
5. **实景必须与主题一致**：逐页从行业实景库取场景；**严禁全篇复用同一张背景**；用户提供企业真实照片素材时优先参考其色调
6. **实景不可喧宾夺主**：去饱和、高调、低对比 + VEIL 罩色；negative_prompt 须包含 "oversaturated photo background, photo overpowering foreground content, dark heavy photo"
7. **标题不入图**：顶部15%留白，标题以文字形式单独交付
8. **尺寸固定**：始终使用 `2752*1536`（16:9高清），不可更改
9. **thinking_mode必须开启**：每次生成均须开启，保障复杂布局质量
10. **文字完整性**：中文正文内容必须完整出现在Prompt中
11. **文件命名规范**：`<企业简称>-<内容主题>-general-ppt.png`，存入 tmp 目录
12. **风格纯净**：Prompt中不得出现深色/霓虹/星空/赛博朋克描述，保持明亮浅色渐变统一基调
13. **金色与POSITIVE只作点缀**：品牌主色始终是第一强调色；品牌主色为绿系时 POSITIVE 改 BRAND_DEEP 或金色，避免与主色混淆

---

## 与专用技能的边界

- 已有专属风格的客户（凯盛浩丰、一颗大/番茄鲜果风等）→ 继续使用对应专用技能，效果更贴合
- 本技能面向**任意尚无专属风格的企业**：输入 = 企业名称（+可选页面内容/截图），自动完成品牌调研、取色、风格适配与页面生成

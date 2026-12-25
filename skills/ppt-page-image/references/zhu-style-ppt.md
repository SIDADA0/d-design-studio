---
name: zhu-style-ppt
display_name: Zhu Style PPT 图片生成（四主题模式）
description: 生成"朱式"PPT内容页图片，支持深色科技风（紫黑星空）、浅色科技商务风（毛玻璃光晕）、淡紫科技风（紫调实景+流光粒子）和淡蓝科技风（蓝调实景+毛玻璃白卡，背景实景完全契合当页主题）四套主题，两种输入方式（纯Prompt/截图+Prompt），固定2752×1536，适合Call High高层拜访及各类方案场景
category: presentation
version: 2.4.0
install_source: local
install_method: upload
enabled_at: 1784686511202
---

# Zhu Style PPT 图片生成技能（四主题模式）

## 功能定位

生成**"朱式"高级感PPT内容页图片**，支持**深色科技风**、**浅色科技商务风**、**淡紫科技风**与**淡蓝科技风**四套主题，可直接贴入PPT使用。

**两种输入模式**：
- **模式A（纯Prompt）**：用户给出文字描述，直接生成对应PPT页面图片
- **模式B（截图+Prompt）**：用户上传现有PPT截图，配合描述，将其重新渲染为目标风格

**四种输出风格**：
- **深色模式（Dark）**：深空紫黑+霓虹紫高亮，赛博朋克科技感，适合高管演示、科技发布会、视频录制
- **浅色模式（Light）**：浅蓝白渐变+毛玻璃卡片+淡紫光晕，科技感与商务亲和力兼具，适合商务提案、日间汇报、客户演示
- **淡紫模式（Lavender）**：淡紫白渐变+去饱和紫调实景（实景主体随内容主题匹配）+流光粒子波纹+毛玻璃白卡，沉浸科技感与商务感兼具，适合各行业方案、行业图谱、大屏可视化汇报
- **淡蓝模式（Light Blue）**：淡蓝白渐变+**高调蓝调全幅实景（实景画面完全契合当页主题/行业）**+钉钉蓝强调+毛玻璃白卡+Before/After橙绿对比，明亮通透、实景沉浸、企业级科技感，适合制造业/各行业解决方案、业务全景图、场景对比、大屏方案汇报

---

## 风格规范

### 深色科技风（Dark Theme）—— 核心基调
- 深空紫黑、科技酷炫、高级大气
- 适合高层拜访（Call High）、C-Suite 演示、视频录制
- **禁止**：白色背景、极简商务风、卡通风、低饱和灰调

#### 深色配色规范
| 用途 | 颜色值 |
|------|--------|
| 背景深色 | #080412 |
| 背景中心渐变 | #120820 |
| 卡片背景 | #16112A |
| 边框/分隔 | #2A1F45 |
| 主强调色 | #7C3AED |
| 亮紫强调 | #A78BFA |
| 最亮强调 | #C084FC |
| 正文白色 | #F8F7FF |
| 次要文字 | #8B7FA8 |
| ⭐ 关键标签/section title | **#FFFFFF 纯白 + 紫色外辉光**（如"连接系统"、"职责边界"等重点词）|
| ⭐ icon 图标 | **#FFFFFF 白色 / #E0D0FF 亮白紫 + 强发光**（绝不用深紫色）|
| 辅助正文 | #D4C8F0 亮薰衣草白（提亮版次要文字）|

#### 深色视觉元素规范
- **卡片**：半透明磨砂玻璃质感（glass morphism），带紫色外发光
- **数字/关键词**：辉光效果突出显示
- **分隔线**：发光细线，非普通实线
- **⭐ 关键标签/section title**：必须使用 **#FFFFFF 纯白 + 软紫色外辉光**（text-shadow: 0 0 12px rgba(192,132,252,0.9)），如"连接人"、"连接系统"、"连接行动"、"职责边界"、"统一交互层"等所有重点标签——绝不使用深紫色，否则版面暗淡
- **⭐ icon 图标**：必须使用 **#FFFFFF 白色或 #E0D0FF 亮白紫 + 强发光**（box-shadow: 0 0 16px rgba(192,132,252,0.8)），在深色背景上清晰可见——绝不使用深紫/暗紫
- **箭头/连接**：渐变发光箭头（#7C3AED → #C084FC）带粒子尾迹

---

### 浅色科技商务风（Light Theme）
- 明亮通透、科技与商务兼具、毛玻璃质感
- 适合商务提案、日间汇报、打印输出、客户演示
- **禁止**：深色背景、霓虹发光过强、赛博朋克风格

#### 浅色配色规范
| 用途 | 颜色值 |
|------|--------|
| 背景主色（左上） | #F8F9FC 极浅灰白 |
| 背景渐变（右下） | #F0F3FA 浅紫灰 |
| 背景光晕 | #D4B0FF（30%透明度）右上角 |
| 主卡片背景 | #EDE7F6（98%不透明）|
| 主卡片边框 | #C4B0FF / #B890FF |
| 次卡片背景 | #F5F6FA（95%不透明）|
| 次卡片边框 | #D9DCE5 浅灰虚线 |
| 主文字 | #333333 深灰 |
| 辅助文字 | #555555 中灰 |
| 强调/标题 | #FFD700 金色 |
| 列表符号/辅助强调 | #A880FF 中紫 |
| AI标签背景 | #D4B0FF → #A880FF 渐变紫 |
| 箭头 | #A880FF → #F0E6FF 渐变淡紫 |

#### 浅色视觉元素规范
- **卡片**：毛玻璃磨砂质感，淡紫色边框+轻柔外发光
- **主要卡片**：内侧紫色光晕 rgba(200,176,255,0.3)，外发光 rgba(184,144,255,0.5)
- **AI标签**：D4B0FF→A880FF垂直渐变，白色文字，外发光
- **箭头**：水平渐变淡紫，带轻柔外发光，尾部轻微模糊增强速度感
- **人物图标（次）**：#D9DCE5 浅灰剪影，带虚线连接
- **人物图标（主）**：#FFFFFF 白色剪影，带轻微白色光晕

---

### 淡紫科技风（Lavender Tech Theme）
- 淡紫通透、沉浸实景、科技气质与商务感兼具
- 核心差异：在浅色毛玻璃基底上，叠加**去饱和紫调实景照片**作为氛围背景，配合**底部流光粒子波纹**与**顶部微弱电路走线**，营造大屏可视化、行业图谱般的沉浸科技感
- ⭐ **实景背景必须与本页内容主题相符**（如：制造业→智能工厂/机械臂；金融→城市天际线；医疗→医院/实验室；办公协作/AI→现代办公/数据中心；教育→校园/课堂），**不得默认套用工厂/机械臂等与内容无关的画面**
- 适合各行业方案、行业全景图/图谱、大屏数据可视化、行业汇报（实景随主题切换）
- **禁止**：纯黑/深色背景、霓虹发光过强、赛博朋克、实景照片饱和度过高或喧宾夺主、**实景与页面内容主题不符**

#### 淡紫配色规范
| 用途 | 颜色值 |
|------|--------|
| 背景主色（顶部/左上） | #FAF8FE 近白紫 |
| 背景渐变（中/右下） | #EDE7F9 → #E3DAF4 淡紫 |
| 紫调实景叠层 | 去饱和淡紫实景，**主体须与本页内容主题匹配**（行业/场景对应），冷紫调、高调低对比 |
| 实景滤镜罩色 | rgba(150,120,220,0.35) 淡紫罩色 |
| 主卡片背景 | rgba(255,255,255,0.72) 白色毛玻璃 |
| 主卡片边框 | #C9BCEC / #B7A5E6 淡紫 |
| 内层内容盒 | #FFFFFF / #F6F3FC 半透明 |
| 次卡片/HUD 面板 | rgba(255,255,255,0.55) 半透明白 |
| 主强调紫 | #7C5CE6 |
| 深紫（关键词/小标题） | #5B3A9E |
| 亮紫高光 | #A78BFA |
| 数据/数字强调 | #7C3AED 粗体紫 |
| 主文字 | #3A3550 深紫灰 |
| 辅助文字 | #6B6580 中紫灰 |
| 流光波纹/粒子 | #B39DEB 发光紫带 + 白色粒子点 |
| 电路走线（顶部） | #B8A8E0 细线 |
| 图标 | #7C5CE6 线性图标 + 白底圆角徽章 |
| 箭头 | #8B5CF6 → #A78BFA 实心紫渐变 |

#### 淡紫视觉元素规范
- **卡片**：白色毛玻璃磨砂质感，淡紫色边框(#C9BCEC)+轻柔外发光 rgba(180,150,230,0.4)；常用「大圆角外框+内嵌白色小内容盒」的嵌套结构
- **实景背景**：去饱和、高调的紫调实景，**画面主体必须与本页内容主题/所属行业匹配**（如内容讲AI办公→现代办公/数据中心；讲制造业→工厂/机械臂；讲金融→城市天际线），叠加 rgba(150,120,220,0.35) 淡紫罩色，仅作氛围底，绝不与前景内容争抢注意力；严禁套用与内容无关的画面
- **流光粒子波纹**：底部/左下角流动的发光紫色光带(#B39DEB)+白色粒子尘，暗示数据流与速度感
- **电路走线**：顶部区域极淡的 #B8A8E0 细电路线，微弱点缀
- **图标**：#7C5CE6 线性图标，置于白底圆角方形徽章内
- **数字/数据**：#7C3AED 粗体紫突出（环形图/折线/柱状图均用紫色渐变）
- **箭头/连接**：实心紫渐变(#8B5CF6→#A78BFA)，可用大号立体 chevron 箭头或 ">>" 双箭头标记
- **HUD 元素**：右上/边角可放置半透明白色环形仪表、进度环等轻科技 HUD 组件（淡紫描边）

---

### 淡蓝科技风（Light Blue Tech Theme）
- 淡蓝通透、实景沉浸、钉钉蓝强调、企业级明亮科技感
- 核心差异：在淡蓝白渐变基底上，铺满一张**高调、去饱和的蓝调全幅实景照片**作为背景，配合**钉钉蓝(#1A6FE8)高亮**、**白色毛玻璃卡片**、**底部蓝色流光数据波纹**，以及**Before/After 橙红↔翠绿的强对比**，营造制造业/工业方案、业务全景、大屏可视化般的明亮实景科技感
- ⭐⭐ **本风格的灵魂特色：背景实景照片必须"完全契合当页内容主题"**——每一页的实景画面都要与该页所讲的具体场景/环节/行业精准对应（如：库存物料管理→仓库货架/扫码入库；售后工单管理→客服中心/呼叫坐席；生产制造→车间产线/机械臂；研发设计→研发办公/3D建模；供应链→物流货车/园区；总结页→数字化智能工厂全景）。**背景不是通用装饰，而是"这一页在讲什么，背景就是什么现场"**，务必逐页量身匹配，不得全篇套用同一张工厂图
- 实景保持高调（high-key）、去饱和、蓝白罩色，明亮通透，让上层白色毛玻璃卡片清晰可读、内容始终是焦点
- 适合制造业/各行业解决方案、业务全链路场景图、Before/After 场景对比、产品能力总结、大屏方案汇报
- **禁止**：纯黑/深色背景、霓虹发光过强、赛博朋克、紫调主色（那是淡紫风）、实景饱和度过高或压暗喧宾夺主、**实景与当页主题不符或全篇复用同一张背景图**

#### 淡蓝配色规范
| 用途 | 颜色值 |
|------|--------|
| 背景主色（顶部/左上） | #EEF4FB 近白蓝 |
| 背景渐变（中/右下） | #E1EBFA → #D0DEF1 淡蓝 |
| 蓝调实景叠层 | 去饱和高调实景，**画面主体须与当页主题/场景精准匹配**，冷蓝白调、高调低对比 |
| 实景滤镜罩色 | rgba(120,165,225,0.30) 淡蓝罩色 |
| 主卡片背景 | rgba(255,255,255,0.80) 白色毛玻璃 |
| 主卡片边框 | #BCD4F5 / #A9C7F0 淡蓝 |
| 内层内容盒 | #FFFFFF / #F2F7FD 半透明 |
| 次卡片/HUD 面板 | rgba(255,255,255,0.60) 半透明白 |
| 主强调蓝（钉钉蓝） | #1A6FE8 |
| 深蓝（毛笔标题/关键词） | #123FB8 / #0B3FD1 |
| 亮蓝高光 | #4A90F2 / #5AA0FF |
| 数据/数字强调 | #1A6FE8 粗体蓝 |
| 预警/风险数字 | #E8492B 橙红 |
| Before（痛点强调） | #FF6B35 / #E8492B 橙红 |
| After（收益强调） | #22B573 / #2FB98A 翠绿 |
| 主文字 | #2A3550 深蓝灰 |
| 辅助文字 | #5A6580 中蓝灰 |
| 流光波纹/粒子 | #6FA8F0 发光蓝带 + 白色粒子点 |
| 电路走线（顶部） | #A9C7F0 细线 |
| 图标 | #1A6FE8 线性图标 + 白底圆角徽章 |
| 箭头 | #1A6FE8 → #5AA0FF 实心蓝渐变 |

#### 淡蓝视觉元素规范
- **卡片**：白色毛玻璃磨砂质感，淡蓝色边框(#BCD4F5)+轻柔外发光 rgba(120,165,225,0.4)；常用「大圆角外框+内嵌白色小内容盒(#F2F7FD)」的嵌套结构
- **实景背景（灵魂特色）**：铺满整页的去饱和、高调蓝调实景照片，**画面主体必须与本页具体内容/场景/行业逐页精准匹配**（讲仓库就是仓库、讲客服就是客服中心、讲产线就是车间机械臂……），叠加 rgba(120,165,225,0.30) 淡蓝罩色，明亮通透仅作沉浸底图，绝不压暗或与前景内容争抢注意力；**严禁全篇套用同一张背景或使用与当页主题无关的画面**
- **Before/After 对比**：左侧 Before 用橙红(#FF6B35)标题+痛点实景/凌乱场景，右侧 After 用翠绿(#22B573)标题+蓝色数字化看板，中间用大号蓝色渐变箭头衔接
- **流光数据波纹**：底部/边缘流动的发光蓝色光带(#6FA8F0)+白色粒子尘，暗示数据流与速度感
- **电路走线**：顶部区域极淡的 #A9C7F0 细电路线，微弱点缀
- **图标**：#1A6FE8 线性图标，置于白底圆角方形徽章内
- **数字/数据**：#1A6FE8 粗体蓝突出（环形图/折线/柱状图均用蓝色渐变），预警数字用 #E8492B 橙红
- **箭头/连接**：实心蓝渐变(#1A6FE8→#5AA0FF)，可用大号立体 chevron 箭头或流程连接线
- **HUD 元素**：右上/边角可放置半透明白色环形仪表、看板卡片、进度环等轻科技 HUD 组件（淡蓝描边）

---

## ⚠️ 版式背景一致性铁律（核心约束）

> **每一张生成的图片，必须严格使用对应风格的固定Prompt段，逐字复制粘贴，不允许任何改写、简化、替换或省略。**

### 【深色模式】固定背景段 — 每次必须逐字使用

```
BACKGROUND: Deep space gradient from pure black (#080412) to deep purple-violet (#120820). Rich nebula clouds in violet and indigo tones softly glowing in the upper-right quadrant. Scattered fine white star particles across the entire background at varying opacity. Subtle hexagonal grid overlay at exactly 5% opacity covering the full canvas. Faint aurora light streaks in deep purple (#2A1F45) running diagonally across the lower-left area.

DECORATIVE: Thin glowing separator lines in #A78BFA, used sparingly and only where they aid the layout. Any floating geometric diamond shapes, circles or particle dots must be EXTREMELY faint — barely-perceptible ghost shapes at 3-5% opacity in deep violet (#16112A), blending almost entirely into the background so they are hardly noticeable and NEVER compete with the content. Decorations must stay minimal, low-contrast and unobtrusive; the text content is always the clear visual focus. NO large, bright or high-contrast diamonds/circles, NO prominent background shapes, NO corner bracket marks, NO L-shaped angle decorations, NO right-angle accent marks at any corner.
```

### 【深色模式】固定结尾段 — 每次必须逐字附加

```
MOOD: Epic, cinematic, grand, executive boardroom quality. Deep space purple-black with controlled luminous accents. Like Apple or Tesla keynote — ultra premium, high visual impact, zero clutter.
```

---

### 【浅色模式】固定背景段 — 每次必须逐字使用

```
BACKGROUND: Soft radial gradient from #F8F9FC (top-left) to #F0F3FA (bottom-right). Semi-transparent lavender glow halo (#D4B0FF at 30% opacity) in the upper-right quadrant, softly radiating toward the lower-left. Subtle light purple-gray (#E6E9F5) transition zones blending naturally into the background. Minimal fine white particle dust scattered lightly. No star fields, no dark nebula clouds, no hexagonal grid.

DECORATIVE: Thin soft separator lines in #C4B0FF with very subtle outer glow rgba(196,176,255,0.4), used sparingly and only where they aid the layout. Any floating geometric diamond shapes, circles or particle dust must be EXTREMELY faint — barely-perceptible ghost shapes at 3-5% opacity in pale lavender (#EDE7F6), blending almost entirely into the white gradient background so they are hardly noticeable and NEVER compete with the content. Decorations must stay minimal, low-contrast and unobtrusive; the text content is always the clear visual focus. Subtle frosted glass texture overlay on card areas only. NO large, bright or high-contrast diamonds/circles, NO prominent background shapes, NO corner bracket marks, NO L-shaped angle decorations, NO right-angle accent marks at any corner.
```

### 【浅色模式】固定结尾段 — 每次必须逐字附加

```
MOOD: Clean, luminous, professional-futuristic. Light glassmorphism surfaces with soft lavender glow accents on white gradient background. Like a premium Apple or Microsoft keynote in daylight — bright, breathable, high visual impact, zero clutter. Business-ready with sci-fi elegance.
```

---

### 【淡紫模式】固定背景段 — 每次必须逐字使用（⭐仅实景主体一处随内容替换）

```
BACKGROUND: Soft luminous lavender-white gradient from #FAF8FE (top) through #EDE7F9 (middle) to #E3DAF4 (bottom-right). A desaturated, high-key photographic scene THAT MATCHES THE SLIDE TOPIC — {{CONTENT-MATCHED SCENE: replace with a real-world scene fitting this page's subject/industry, e.g. modern open-plan office & data center for AI/office/collaboration topics, city skyline & trading floor for finance, hospital & lab for healthcare, smart factory & robotic arms ONLY for manufacturing topics}} — is softly blended into the middle-right and lower portion of the canvas, heavily tinted in cool lavender-violet with an rgba(150,120,220,0.35) wash so it reads as an atmospheric backdrop and NEVER competes with the foreground content. Graceful flowing luminous violet light ribbons (#B39DEB) laced with fine glowing white particle dust stream across the lower-left and bottom edge, suggesting data flow and speed. Extremely faint thin circuit-trace lines in #B8A8E0 run subtly across the upper background area only. No dark background, no black, no star fields, no dark nebula clouds.

DECORATIVE: Frosted-glass translucent white cards (rgba(255,255,255,0.72)) with soft lavender borders (#C9BCEC) and gentle outer glow rgba(180,150,230,0.4), often using a large rounded outer frame containing nested near-white inner content boxes (#F6F3FC). Line-style purple icons (#7C5CE6) sit inside small white rounded-square badges. Thin soft separator lines in #C9BCEC, used sparingly and only where they aid the layout. Any floating geometric diamond shapes, circles or particle dust must be EXTREMELY faint — barely-perceptible ghost shapes at 3-5% opacity in pale lavender (#EDE7F9), blending almost entirely into the gradient so they are hardly noticeable and NEVER compete with the content. The content-relevant purple-tinted photographic backdrop must stay low-contrast, muted and atmospheric. Decorations must stay minimal, low-contrast and unobtrusive; the text content is always the clear visual focus. NO large, bright or high-contrast diamonds/circles, NO prominent background shapes, NO corner bracket marks, NO L-shaped angle decorations, NO right-angle accent marks at any corner.
```

> ⭐ **淡紫模式专属规则（仅对本风格生效）**：上述固定段中，**唯一允许改动的就是 `{{CONTENT-MATCHED SCENE}}` 实景主体**——必须替换为与当页内容主题/行业相符的真实场景，其余文字仍须逐字保留。**严禁**在与主题无关时默认套用「工厂/机械臂/产线」画面（只有制造业内容才用工厂机械臂）。深色/浅色两套风格不含实景照片，此规则对它们不生效。

### 【淡紫模式】固定结尾段 — 每次必须逐字附加

```
MOOD: Bright, immersive, tech-forward yet approachable. Light lavender glassmorphism surfaces float over a soft purple-tinted, content-relevant photographic backdrop with flowing luminous violet light ribbons. Like a premium Chinese enterprise tech keynote or large-screen data visualization — airy, sophisticated, high visual impact, zero clutter. Real-world context meets elegant lavender futurism.
```

---

### 【淡蓝模式】固定背景段 — 每次必须逐字使用（⭐仅实景主体一处随内容替换）

```
BACKGROUND: Soft luminous light-blue-white gradient from #EEF4FB (top-left) through #E1EBFA (middle) to #D0DEF1 (bottom-right). A full-bleed, desaturated, HIGH-KEY photographic scene THAT FULLY MATCHES THE SLIDE TOPIC — {{CONTENT-MATCHED SCENE: replace with a real-world scene precisely fitting THIS page's specific subject/step/industry, e.g. warehouse racks & barcode scan-in for inventory topics, call-center & support agents for after-sales ticketing, workshop production line & robotic arms for manufacturing, R&D office & 3D modeling for product design, logistics trucks & yard for supply chain, panoramic digital smart factory for a summary page}} — fills the entire canvas, tinted in cool blue-white with an rgba(120,165,225,0.30) wash and kept bright and airy so white frosted-glass cards stay perfectly readable on top and the photo NEVER competes with the foreground content. Graceful flowing luminous blue light ribbons (#6FA8F0) laced with fine glowing white particle dust stream across the lower and bottom edge, suggesting data flow and speed. Extremely faint thin circuit-trace lines in #A9C7F0 run subtly across the upper background area only. No dark background, no black, no star fields, no dark nebula clouds, no purple-dominant tint.

DECORATIVE: Frosted-glass translucent white cards (rgba(255,255,255,0.80)) with soft light-blue borders (#BCD4F5) and gentle outer glow rgba(120,165,225,0.4), often using a large rounded outer frame containing nested near-white inner content boxes (#F2F7FD). Line-style blue icons (#1A6FE8) sit inside small white rounded-square badges. Data numbers and charts (ring / line / bar) use DingTalk blue (#1A6FE8) gradients, with warning figures in orange-red (#E8492B); Before/After comparisons use orange-red (#FF6B35) for pain points and green (#22B573) for gains. Thin soft separator lines in #BCD4F5, used sparingly and only where they aid the layout. Any floating geometric diamond shapes, circles or particle dust must be EXTREMELY faint — barely-perceptible ghost shapes at 3-5% opacity in pale blue (#E1EBFA), blending almost entirely into the gradient so they are hardly noticeable and NEVER compete with the content. The content-relevant blue-tinted photographic backdrop must stay high-key, low-contrast and atmospheric. Decorations must stay minimal, low-contrast and unobtrusive; the text content is always the clear visual focus. NO large, bright or high-contrast diamonds/circles, NO prominent background shapes, NO corner bracket marks, NO L-shaped angle decorations, NO right-angle accent marks at any corner.
```

> ⭐ **淡蓝模式专属规则（仅对本风格生效）**：上述固定段中，**唯一允许改动的就是 `{{CONTENT-MATCHED SCENE}}` 实景主体**——它是本风格的灵魂，必须逐页替换为与"当页具体内容/场景/环节/行业"精准对应的真实场景（讲仓库就是仓库、讲客服就是客服中心、讲产线就是车间机械臂、总结页用数字化智能工厂全景……），其余文字仍须逐字保留。**严禁全篇复用同一张背景图，也严禁使用与当页主题无关的画面**。深色/浅色两套风格不含实景照片，此规则对它们不生效；淡紫风为紫调实景、淡蓝风为蓝调实景，两者不可混用。

### 【淡蓝模式】固定结尾段 — 每次必须逐字附加

```
MOOD: Bright, luminous, immersive, enterprise-grade yet approachable. Light-blue glassmorphism surfaces float over a high-key, blue-tinted, page-specific real-world photographic backdrop with flowing luminous blue light ribbons and DingTalk-blue accents. Like a premium Chinese manufacturing/enterprise tech keynote or large-screen solution dashboard — airy, sophisticated, high visual impact, zero clutter. Real-world on-site context meets clean light-blue futurism.
```

---

## ⚠️ 标题处理规则（核心约束）

> **图片内不写任何标题文字。顶部留出约15%高度的空白区域，供用户在PPT中自行添加文本框写标题。**

**执行要求**：
1. Prompt中**不得描述任何 TITLE / 标题 / 页面标题**相关内容
2. 图片顶部保留空白区域（约15%高度），内容主体从顶部15%以下开始排布
3. 交付时，将标题以**纯文字**形式单独输出，供用户复制粘贴到PPT文本框

---

## 操作流程

### Step 1：判断输入模式

- 用户**仅提供文字描述** → 进入**模式A**
- 用户**提供截图（或截图路径）+ 文字描述** → 进入**模式B**

---

### Step 1.5：确认目标风格 ⭐（新增）

**如果用户未明确说明风格，必须询问**：

> "请问您需要生成哪种风格的PPT页面？
> - **深色科技风（Dark）**：紫黑星空+霓虹紫高亮，适合高管演示、Call High、视频录制
> - **浅色科技商务风（Light）**：浅蓝白渐变+毛玻璃卡片，适合商务提案、客户演示、日间汇报
> - **淡紫科技风（Lavender）**：淡紫白渐变+去饱和紫调实景（主体随内容匹配）+流光粒子波纹，适合各行业方案、行业图谱、大屏可视化
> - **淡蓝科技风（Light Blue）**：淡蓝白渐变+高调蓝调全幅实景（背景完全契合当页主题）+钉钉蓝强调+Before/After橙绿对比，适合制造业/各行业方案、业务全景图、场景对比、大屏方案汇报"

**如果用户已明确说明**（如"深色"、"紫黑风"、"浅色"、"商务风"、"淡紫风"、"淡紫科技风"、"紫调实景"、"淡蓝风"、"淡蓝科技风"、"蓝调实景"、"钉钉蓝风"、"制造业风"等），直接进入下一步。

---

### Step 2A（模式A）：纯Prompt生成

根据用户的文字描述，判断页面类型，构建完整生成Prompt。

**页面类型与布局参考**：

| 内容类型 | 推荐布局 |
|----------|----------|
| 对比/Before-After | 双列对比 + 发光分隔线 + 大型发光箭头 |
| 时间轴/路线图 | 竖向发光时间轴 + 阶段卡片 |
| 三大能力/特性 | 三卡片横排 + 图标 + 发光边框 |
| 数据/统计 | KPI卡片 + 引用卡片 + 场景网格 |
| 核心观点/金句 | 大字引用块 + 背景视觉元素 |
| 封底/结语 | 中心发光球体 + 核心金句 + 承诺条 |

#### 深色模式 Prompt 完整结构（模式A）

```
A visually stunning, ultra-premium dark purple-black PowerPoint slide content page with sci-fi tech aesthetic. 16:9 widescreen. NO title text anywhere in the image. Leave the top 15% of the canvas completely empty as a blank title area for the user to add text later in PowerPoint.

BACKGROUND: Deep space gradient from pure black (#080412) to deep purple-violet (#120820). Rich nebula clouds in violet and indigo tones softly glowing in the upper-right quadrant. Scattered fine white star particles across the entire background at varying opacity. Subtle hexagonal grid overlay at exactly 5% opacity covering the full canvas. Faint aurora light streaks in deep purple (#2A1F45) running diagonally across the lower-left area.

DECORATIVE: Thin glowing separator lines in #A78BFA, used sparingly and only where they aid the layout. Any floating geometric diamond shapes, circles or particle dots must be EXTREMELY faint — barely-perceptible ghost shapes at 3-5% opacity in deep violet (#16112A), blending almost entirely into the background so they are hardly noticeable and NEVER compete with the content. Decorations must stay minimal, low-contrast and unobtrusive; the text content is always the clear visual focus. NO large, bright or high-contrast diamonds/circles, NO prominent background shapes, NO corner bracket marks, NO L-shaped angle decorations, NO right-angle accent marks at any corner.

[此处插入：根据用户内容定制的布局与文字描述，内容主体从顶部15%以下开始排布]

⭐ CRITICAL BRIGHTNESS RULE — ALL KEY LABELS, SECTION TITLES AND ICONS MUST BE BRIGHT WHITE OR LUMINOUS, NEVER DARK PURPLE:
- Every section label and key term (e.g. "连接人", "连接工作", "连接系统", "连接行动", "职责边界", "统一交互层", "协同层", "执行层", and ALL similar emphasis labels) MUST be rendered in pure bright WHITE #FFFFFF with a soft purple outer glow (text-shadow: 0 0 12px rgba(192,132,252,0.9)) — absolutely NOT dark purple, NOT muted, NOT dim. They should shine like stars in the night sky.
- ALL icon graphics / icon badges: MUST be rendered in bright luminous WHITE #FFFFFF or bright #E0D0FF with strong glowing aura (box-shadow: 0 0 16px rgba(192,132,252,0.8)) — NOT dark purple, NOT low-contrast.
- Column header titles: bright WHITE #FFFFFF with #C084FC glow halo, bold and crisp.
- Sub-body / description text: #D4C8F0 bright lavender-white, clearly readable.
- Key emphasis words / numbers: pure WHITE with bright #C084FC glow.
- OVERALL BRIGHTNESS PRINCIPLE: The layout must feel BRIGHT, CRISP and LUMINOUS — all key labels, icons and titles should POP against the dark background, creating strong contrast and a premium, airy feel.

MOOD: Epic, cinematic, grand, executive boardroom quality. Deep space purple-black with controlled luminous accents. Like Apple or Tesla keynote — ultra premium, high visual impact, zero clutter.
```

**调用参数（深色模式A）**：
```python
generate_image(
    prompt=<按上方结构拼接好的完整prompt>,
    negative_prompt="watermark, distortion, low quality, white background, plain boring layout, excessive text clutter, neon green, neon red, cartoon style, childish, amateur, pixelated, blurry, corner brackets, right angle marks, L-shaped corner decorations, title text at top, prominent background shapes, large diamonds, bright diamonds, high-contrast decorative shapes, distracting background circles, busy background patterns, decorations competing with content, dark muddy icons, dark purple icons, low contrast labels, dim section titles, muted colors",
    size="2752*1536",
    artifact_name="<内容主题>-dark-zhu-style-ppt.png",
    extra_parameters={"thinking_mode": True}
)
```

---

#### 浅色模式 Prompt 完整结构（模式A）

```
A visually stunning, ultra-premium light glassmorphism PowerPoint slide content page with modern tech-business aesthetic. 16:9 widescreen. NO title text anywhere in the image. Leave the top 15% of the canvas completely empty as a blank title area for the user to add text later in PowerPoint.

BACKGROUND: Soft radial gradient from #F8F9FC (top-left) to #F0F3FA (bottom-right). Semi-transparent lavender glow halo (#D4B0FF at 30% opacity) in the upper-right quadrant, softly radiating toward the lower-left. Subtle light purple-gray (#E6E9F5) transition zones blending naturally into the background. Minimal fine white particle dust scattered lightly. No star fields, no dark nebula clouds, no hexagonal grid.

DECORATIVE: Thin soft separator lines in #C4B0FF with very subtle outer glow rgba(196,176,255,0.4), used sparingly and only where they aid the layout. Any floating geometric diamond shapes, circles or particle dust must be EXTREMELY faint — barely-perceptible ghost shapes at 3-5% opacity in pale lavender (#EDE7F6), blending almost entirely into the white gradient background so they are hardly noticeable and NEVER compete with the content. Decorations must stay minimal, low-contrast and unobtrusive; the text content is always the clear visual focus. Subtle frosted glass texture overlay on card areas only. NO large, bright or high-contrast diamonds/circles, NO prominent background shapes, NO corner bracket marks, NO L-shaped angle decorations, NO right-angle accent marks at any corner.

[此处插入：根据用户内容定制的布局与文字描述，内容主体从顶部15%以下开始排布]
关键配色参考：
- 主卡片：#EDE7F6背景，#C4B0FF边框，外发光rgba(184,144,255,0.5)，内发光rgba(200,176,255,0.3)
- 次卡片：#F5F6FA背景，#D9DCE5边框，轻微阴影rgba(0,0,0,0.05)
- AI标签：#D4B0FF→#A880FF垂直渐变，白色文字，外发光rgba(212,176,255,0.8)
- 箭头：#A880FF→#F0E6FF水平渐变，外发光rgba(212,176,255,0.8)
- 主文字：#333333深灰；强调/标题：#FFD700金色；列表符号：#A880FF中紫

MOOD: Clean, luminous, professional-futuristic. Light glassmorphism surfaces with soft lavender glow accents on white gradient background. Like a premium Apple or Microsoft keynote in daylight — bright, breathable, high visual impact, zero clutter. Business-ready with sci-fi elegance.
```

**调用参数（浅色模式A）**：
```python
generate_image(
    prompt=<按上方结构拼接好的完整prompt>,
    negative_prompt="watermark, distortion, low quality, dark background, black background, excessive neon glow, cyberpunk, cartoon style, amateur, pixelated, blurry, corner brackets, right angle marks, L-shaped corner decorations, title text at top, prominent background shapes, large diamonds, bright diamonds, high-contrast decorative shapes, distracting background circles, busy background patterns, decorations competing with content",
    size="2752*1536",
    artifact_name="<内容主题>-light-zhu-style-ppt.png",
    extra_parameters={"thinking_mode": True}
)
```

---

#### 淡紫模式 Prompt 完整结构（模式A）

```
A visually stunning, ultra-premium light lavender PowerPoint slide content page with immersive tech aesthetic. 16:9 widescreen. NO title text anywhere in the image. Leave the top 15% of the canvas completely empty as a blank title area for the user to add text later in PowerPoint.

BACKGROUND: Soft luminous lavender-white gradient from #FAF8FE (top) through #EDE7F9 (middle) to #E3DAF4 (bottom-right). A desaturated, high-key photographic scene THAT MATCHES THE SLIDE TOPIC — {{CONTENT-MATCHED SCENE: replace with a real-world scene fitting this page's subject/industry, e.g. modern open-plan office & data center for AI/office/collaboration topics, city skyline & trading floor for finance, hospital & lab for healthcare, smart factory & robotic arms ONLY for manufacturing topics}} — is softly blended into the middle-right and lower portion of the canvas, heavily tinted in cool lavender-violet with an rgba(150,120,220,0.35) wash so it reads as an atmospheric backdrop and NEVER competes with the foreground content. Graceful flowing luminous violet light ribbons (#B39DEB) laced with fine glowing white particle dust stream across the lower-left and bottom edge, suggesting data flow and speed. Extremely faint thin circuit-trace lines in #B8A8E0 run subtly across the upper background area only. No dark background, no black, no star fields, no dark nebula clouds.

DECORATIVE: Frosted-glass translucent white cards (rgba(255,255,255,0.72)) with soft lavender borders (#C9BCEC) and gentle outer glow rgba(180,150,230,0.4), often using a large rounded outer frame containing nested near-white inner content boxes (#F6F3FC). Line-style purple icons (#7C5CE6) sit inside small white rounded-square badges. Thin soft separator lines in #C9BCEC, used sparingly and only where they aid the layout. Any floating geometric diamond shapes, circles or particle dust must be EXTREMELY faint — barely-perceptible ghost shapes at 3-5% opacity in pale lavender (#EDE7F9), blending almost entirely into the gradient so they are hardly noticeable and NEVER compete with the content. The content-relevant purple-tinted photographic backdrop must stay low-contrast, muted and atmospheric. Decorations must stay minimal, low-contrast and unobtrusive; the text content is always the clear visual focus. NO large, bright or high-contrast diamonds/circles, NO prominent background shapes, NO corner bracket marks, NO L-shaped angle decorations, NO right-angle accent marks at any corner.

[此处插入：根据用户内容定制的布局与文字描述，内容主体从顶部15%以下开始排布]
关键配色参考：
- ⭐实景背景：把 {{CONTENT-MATCHED SCENE}} 替换为与本页主题/行业相符的去饱和淡紫实景（切勿默认用工厂机械臂，除非内容就是制造业）
- 主卡片：rgba(255,255,255,0.72)白色毛玻璃背景，#C9BCEC边框，外发光rgba(180,150,230,0.4)；大圆角外框内嵌#F6F3FC白色小内容盒
- 次卡片/HUD面板：rgba(255,255,255,0.55)半透明白，淡紫描边
- 图标：#7C5CE6线性图标，置于白底圆角方形徽章内
- 箭头：#8B5CF6→#A78BFA实心紫渐变，可用大号立体chevron或">>"双箭头
- 主文字：#3A3550深紫灰；辅助文字：#6B6580中紫灰
- 关键词/小标题：#5B3A9E深紫；数字/数据强调：#7C3AED粗体紫（图表用紫色渐变）

MOOD: Bright, immersive, tech-forward yet approachable. Light lavender glassmorphism surfaces float over a soft purple-tinted, content-relevant photographic backdrop with flowing luminous violet light ribbons. Like a premium Chinese enterprise tech keynote or large-screen data visualization — airy, sophisticated, high visual impact, zero clutter. Real-world context meets elegant lavender futurism.
```

**调用参数（淡紫模式A）**：
```python
generate_image(
    prompt=<按上方结构拼接好的完整prompt>,
    negative_prompt="watermark, distortion, low quality, dark background, black background, excessive neon glow, cyberpunk, cartoon style, amateur, pixelated, blurry, corner brackets, right angle marks, L-shaped corner decorations, title text at top, prominent background shapes, large diamonds, bright diamonds, high-contrast decorative shapes, distracting background circles, busy background patterns, decorations competing with content, oversaturated photo background, photo overpowering foreground content, dark heavy photo",
    size="2752*1536",
    artifact_name="<内容主题>-lavender-zhu-style-ppt.png",
    extra_parameters={"thinking_mode": True}
)
```

---

#### 淡蓝模式 Prompt 完整结构（模式A）

```
A visually stunning, ultra-premium light-blue PowerPoint slide content page with immersive real-world tech aesthetic. 16:9 widescreen. NO title text anywhere in the image. Leave the top 15% of the canvas completely empty as a blank title area for the user to add text later in PowerPoint.

BACKGROUND: Soft luminous light-blue-white gradient from #EEF4FB (top-left) through #E1EBFA (middle) to #D0DEF1 (bottom-right). A full-bleed, desaturated, HIGH-KEY photographic scene THAT FULLY MATCHES THE SLIDE TOPIC — {{CONTENT-MATCHED SCENE: replace with a real-world scene precisely fitting THIS page's specific subject/step/industry, e.g. warehouse racks & barcode scan-in for inventory topics, call-center & support agents for after-sales ticketing, workshop production line & robotic arms for manufacturing, R&D office & 3D modeling for product design, logistics trucks & yard for supply chain, panoramic digital smart factory for a summary page}} — fills the entire canvas, tinted in cool blue-white with an rgba(120,165,225,0.30) wash and kept bright and airy so white frosted-glass cards stay perfectly readable on top and the photo NEVER competes with the foreground content. Graceful flowing luminous blue light ribbons (#6FA8F0) laced with fine glowing white particle dust stream across the lower and bottom edge, suggesting data flow and speed. Extremely faint thin circuit-trace lines in #A9C7F0 run subtly across the upper background area only. No dark background, no black, no star fields, no dark nebula clouds, no purple-dominant tint.

DECORATIVE: Frosted-glass translucent white cards (rgba(255,255,255,0.80)) with soft light-blue borders (#BCD4F5) and gentle outer glow rgba(120,165,225,0.4), often using a large rounded outer frame containing nested near-white inner content boxes (#F2F7FD). Line-style blue icons (#1A6FE8) sit inside small white rounded-square badges. Data numbers and charts (ring / line / bar) use DingTalk blue (#1A6FE8) gradients, with warning figures in orange-red (#E8492B); Before/After comparisons use orange-red (#FF6B35) for pain points and green (#22B573) for gains. Thin soft separator lines in #BCD4F5, used sparingly and only where they aid the layout. Any floating geometric diamond shapes, circles or particle dust must be EXTREMELY faint — barely-perceptible ghost shapes at 3-5% opacity in pale blue (#E1EBFA), blending almost entirely into the gradient so they are hardly noticeable and NEVER compete with the content. The content-relevant blue-tinted photographic backdrop must stay high-key, low-contrast and atmospheric. Decorations must stay minimal, low-contrast and unobtrusive; the text content is always the clear visual focus. NO large, bright or high-contrast diamonds/circles, NO prominent background shapes, NO corner bracket marks, NO L-shaped angle decorations, NO right-angle accent marks at any corner.

[此处插入：根据用户内容定制的布局与文字描述，内容主体从顶部15%以下开始排布]
关键配色参考：
- ⭐⭐灵魂特色 · 实景背景：把 {{CONTENT-MATCHED SCENE}} 替换为与"当页具体内容/场景/环节"逐页精准匹配的去饱和高调蓝调实景（讲仓库=仓库、讲客服=客服中心、讲产线=车间机械臂、总结页=数字化智能工厂全景），严禁全篇套用同一张背景或用与主题无关的画面
- 背景渐变：#EEF4FB→#E1EBFA→#D0DEF1；实景罩色rgba(120,165,225,0.30)淡蓝
- 主卡片：rgba(255,255,255,0.80)白色毛玻璃背景，#BCD4F5边框，外发光rgba(120,165,225,0.4)；大圆角外框内嵌#F2F7FD白色小内容盒
- 次卡片/HUD面板：rgba(255,255,255,0.60)半透明白，淡蓝描边
- 图标：#1A6FE8线性图标，置于白底圆角方形徽章内
- 箭头：#1A6FE8→#5AA0FF实心蓝渐变，可用大号立体chevron或流程连接线
- 主文字：#2A3550深蓝灰；辅助文字：#5A6580中蓝灰
- 关键词/毛笔小标题：#123FB8深蓝；数字/数据强调：#1A6FE8粗体蓝（图表用蓝色渐变）；预警数字：#E8492B橙红
- Before痛点：#FF6B35橙红；After收益：#22B573翠绿

MOOD: Bright, luminous, immersive, enterprise-grade yet approachable. Light-blue glassmorphism surfaces float over a high-key, blue-tinted, page-specific real-world photographic backdrop with flowing luminous blue light ribbons and DingTalk-blue accents. Like a premium Chinese manufacturing/enterprise tech keynote or large-screen solution dashboard — airy, sophisticated, high visual impact, zero clutter. Real-world on-site context meets clean light-blue futurism.
```

**调用参数（淡蓝模式A）**：
```python
generate_image(
    prompt=<按上方结构拼接好的完整prompt>,
    negative_prompt="watermark, distortion, low quality, dark background, black background, purple-dominant tint, excessive neon glow, cyberpunk, cartoon style, amateur, pixelated, blurry, corner brackets, right angle marks, L-shaped corner decorations, title text at top, prominent background shapes, large diamonds, bright diamonds, high-contrast decorative shapes, distracting background circles, busy background patterns, decorations competing with content, oversaturated photo background, photo overpowering foreground content, dark heavy photo, background scene unrelated to topic, same repeated background",
    size="2752*1536",
    artifact_name="<内容主题>-lightblue-zhu-style-ppt.png",
    extra_parameters={"thinking_mode": True}
)
```

---

### Step 2B（模式B）：截图+Prompt生成

用户提供了现有PPT截图，需要将其内容重新渲染为目标风格。

1. **提取内容**：若截图文字不清晰，先用 `understand_media` 提取文字内容和结构；若内容已明确（inline multimodal），直接进入下一步
2. **解析布局**：理解原图的页面结构（标题、左右分区、图表类型、文字要点等）
3. **构建Prompt**：按对应风格（深色/浅色/淡紫）的模式A结构拼接，在内容区详细描述原图的布局与所有中文文字（不含标题）

**关键原则**：
- 所有原始中文**正文内容**必须完整保留，不可遗漏
- **原图标题不写入图片**，顶部留白，标题单独文字输出
- 只改变视觉风格，不改变内容逻辑
- 传入原图路径作为 `image_urls` 参考（image-to-image模式）
- 对应风格的BACKGROUND + DECORATIVE + MOOD 三段同样必须逐字使用

**调用参数（深色模式B）**：
```python
generate_image(
    prompt=<按深色模式A结构拼接的完整prompt>,
    image_urls=[<原图本地路径或URL>],
    negative_prompt="watermark, distortion, low quality, white background, plain boring layout, excessive text clutter, neon green, neon red, cartoon style, childish, amateur, pixelated, blurry, corner brackets, right angle marks, L-shaped corner decorations, title text at top, prominent background shapes, large diamonds, bright diamonds, high-contrast decorative shapes, distracting background circles, busy background patterns, decorations competing with content, dark muddy icons, dark purple icons, low contrast labels, dim section titles, muted colors",
    size="2752*1536",
    artifact_name="<内容主题>-dark-zhu-style-ppt.png",
    extra_parameters={"thinking_mode": True}
)
```

**调用参数（浅色模式B）**：
```python
generate_image(
    prompt=<按浅色模式A结构拼接的完整prompt>,
    image_urls=[<原图本地路径或URL>],
    negative_prompt="watermark, distortion, low quality, dark background, black background, excessive neon glow, cyberpunk, cartoon style, amateur, pixelated, blurry, corner brackets, right angle marks, L-shaped corner decorations, title text at top, prominent background shapes, large diamonds, bright diamonds, high-contrast decorative shapes, distracting background circles, busy background patterns, decorations competing with content",
    size="2752*1536",
    artifact_name="<内容主题>-light-zhu-style-ppt.png",
    extra_parameters={"thinking_mode": True}
)
```

**调用参数（淡紫模式B）**：
```python
generate_image(
    prompt=<按淡紫模式A结构拼接的完整prompt>,
    image_urls=[<原图本地路径或URL>],
    negative_prompt="watermark, distortion, low quality, dark background, black background, excessive neon glow, cyberpunk, cartoon style, amateur, pixelated, blurry, corner brackets, right angle marks, L-shaped corner decorations, title text at top, prominent background shapes, large diamonds, bright diamonds, high-contrast decorative shapes, distracting background circles, busy background patterns, decorations competing with content, oversaturated photo background, photo overpowering foreground content, dark heavy photo",
    size="2752*1536",
    artifact_name="<内容主题>-lavender-zhu-style-ppt.png",
    extra_parameters={"thinking_mode": True}
)
```

**调用参数（淡蓝模式B）**：
```python
generate_image(
    prompt=<按淡蓝模式A结构拼接的完整prompt>,
    image_urls=[<原图本地路径或URL>],
    negative_prompt="watermark, distortion, low quality, dark background, black background, purple-dominant tint, excessive neon glow, cyberpunk, cartoon style, amateur, pixelated, blurry, corner brackets, right angle marks, L-shaped corner decorations, title text at top, prominent background shapes, large diamonds, bright diamonds, high-contrast decorative shapes, distracting background circles, busy background patterns, decorations competing with content, oversaturated photo background, photo overpowering foreground content, dark heavy photo, background scene unrelated to topic, same repeated background",
    size="2752*1536",
    artifact_name="<内容主题>-lightblue-zhu-style-ppt.png",
    extra_parameters={"thinking_mode": True}
)
```

---

### Step 3：交付

1. 展示生成的图片
2. 告知保存路径及使用风格（深色/浅色/淡紫/淡蓝）
3. **单独输出标题文字**（格式：`📌 标题文字：<标题内容>`），供用户复制到PPT文本框
4. 简述设计亮点（3-5条）
5. 询问是否需要调整，或是否需要生成对应的**其它版本**（深色/浅色/淡紫/淡蓝互转）

---

## 注意事项

1. **版式背景完全一致**：深色/浅色/淡紫/淡蓝各有一套BACKGROUND、DECORATIVE、MOOD固定文字，每次必须逐字复制，绝不改写。**（淡紫与淡蓝两套模式唯一例外：`{{CONTENT-MATCHED SCENE}}` 实景主体一处必须随内容替换，其余仍逐字保留）**
2. **装饰必须极度淡化（核心）**：背景中的菱形、圆形、粒子等装饰元素一律为3-5%极低透明度的"幽灵形状"，几乎融入背景、绝不喧宾夺主；内容文字永远是唯一视觉焦点。严禁出现大而醒目、高对比、亮色的菱形/圆形背景图形。negative_prompt中须包含"prominent background shapes, large diamonds, bright diamonds, high-contrast decorative shapes, distracting background circles, busy background patterns, decorations competing with content"
3. **禁止四角直角装饰**：四套风格的DECORATIVE段均已移除四角标记，negative_prompt中均须包含"corner brackets, right angle marks, L-shaped corner decorations"
4. **标题不入图**：图片顶部15%留白，任何情况下不在图片内渲染标题文字；标题以文字形式单独交付
5. **尺寸固定**：始终使用 `2752*1536`（16:9高清），不可更改
6. **thinking_mode必须开启**：每次生成均须开启，保障复杂布局质量
7. **文字完整性**：中文正文内容必须完整出现在Prompt中
8. **文件命名规范**：深色用 `<内容主题>-dark-zhu-style-ppt.png`，浅色用 `<内容主题>-light-zhu-style-ppt.png`，淡紫用 `<内容主题>-lavender-zhu-style-ppt.png`，淡蓝用 `<内容主题>-lightblue-zhu-style-ppt.png`，存入 tmp 目录
9. **风格不可混淆**：深色风格Prompt中不得出现浅色/淡紫/淡蓝配色；浅色风格Prompt中不得出现深色/霓虹/星空相关描述；淡紫风格Prompt中不得出现深色/黑底/星空，实景照片须保持去饱和淡紫、低对比、仅作氛围底；淡蓝风格Prompt中不得出现深色/黑底/星空/紫调主色，实景照片须保持去饱和蓝调、高调低对比、明亮通透。淡紫为紫调实景、淡蓝为蓝调实景，二者不可混用
10. **⭐【仅淡紫/淡蓝生效】实景背景必须与内容主题一致**：淡紫、淡蓝两套模式的实景照片，画面主体必须与当页内容主题/所属行业匹配（AI办公→办公/数据中心；金融→城市天际线/交易大厅；医疗→医院/实验室；制造业→工厂/机械臂/产线……）；**严禁在与主题无关时默认套用工厂/机械臂/产线画面**（该画面仅限制造业内容使用）。**淡蓝风尤其强调"逐页量身匹配"——这一页在讲什么，背景就是什么现场（讲仓库=仓库、讲客服=客服中心、讲总结=智能工厂全景），严禁全篇复用同一张背景图**。此规则**只对淡紫/淡蓝科技风生效**，深色/浅色不含实景照片、不适用。
11. **淡紫/淡蓝实景不可喧宾夺主**：实景照片必须去饱和、高调、低对比，叠加对应罩色（淡紫罩/淡蓝罩），仅作氛围背景，保证上层白色毛玻璃卡片清晰可读；negative_prompt须包含"oversaturated photo background, photo overpowering foreground content, dark heavy photo"
12. **可同时生成多版**：如果用户明确要同时看多种风格，可并行调用多次 `generate_image`（不同artifact_name），一次交付多张
13. **⭐【深色模式核心】关键标签与icon必须提亮**：深色风格中，所有section title（如"连接系统"、"连接行动"、"职责边界"、"统一交互层"等重点标签）和icon图标，必须使用 **#FFFFFF 纯白+紫色外辉光**，绝不使用深紫色——深紫标签在深色背景上几乎不可见，会导致版面暗淡失去高级感。negative_prompt须包含"dark purple icons, dark muddy icons, low contrast labels, dim section titles, muted colors"

---

## 风格速查对照表

| 元素 | 深色科技风（Dark） | 浅色科技商务风（Light） | 淡紫科技风（Lavender） | 淡蓝科技风（Light Blue） |
|------|------------------|----------------------|----------------------|----------------------|
| 背景 | #080412 深空黑+紫色星云 | #F8F9FC→#F0F3FA 渐变+淡紫光晕 | #FAF8FE→#E3DAF4 淡紫渐变+去饱和紫调实景（主体随内容匹配）+流光粒子 | #EEF4FB→#D0DEF1 淡蓝渐变+高调蓝调全幅实景（背景完全契合当页主题）+蓝色流光波纹 |
| 主卡片背景 | #16112A 半透明深紫黑 | #EDE7F6 浅紫灰毛玻璃 | rgba(255,255,255,0.72) 白色毛玻璃 | rgba(255,255,255,0.80) 白色毛玻璃 |
| 主卡片边框 | #7C3AED 霓虹亮紫发光 | #C4B0FF 淡紫轻发光 | #C9BCEC 淡紫轻发光 | #BCD4F5 淡蓝轻发光 |
| 次卡片背景 | #16112A 深紫黑 | #F5F6FA 极浅灰 | #F6F3FC / rgba(255,255,255,0.55) 半透明白 | #F2F7FD / rgba(255,255,255,0.60) 半透明白 |
| 次卡片边框 | #2A1F45 暗紫 | #D9DCE5 浅灰虚线 | #C9BCEC 淡紫细线 | #BCD4F5 淡蓝细线 |
| 主文字 | #F8F7FF 近白 | #333333 深灰 | #3A3550 深紫灰 | #2A3550 深蓝灰 |
| 强调标题 | #C084FC 亮紫辉光 | #FFD700 金色 | #5B3A9E 深紫 / #7C3AED 粗体紫 | #123FB8 深蓝 / #1A6FE8 粗体蓝（预警#E8492B橙红）|
| AI 标签 | #2A1F45 深紫底+#7C3AED边 | #D4B0FF→#A880FF 渐变紫 | 白底圆角徽章+#7C5CE6 线性图标 | 白底圆角徽章+#1A6FE8 线性图标 |
| 箭头 | #7C3AED→#C084FC 霓虹紫粒子流 | #A880FF→#F0E6FF 渐变淡紫 | #8B5CF6→#A78BFA 实心紫渐变 | #1A6FE8→#5AA0FF 实心蓝渐变 |
| 整体氛围 | Epic · 赛博朋克 · 夜间感 | Clean · 毛玻璃 · 商务感 | Immersive · 紫调实景 · 大屏科技感 | Immersive · 蓝调实景（逐页契合主题）· Before/After对比 · 企业级明亮科技感 |
| 适用场景 | Call High · 科技发布 · 视频录制 | 商务提案 · 客户演示 · 日间汇报 | 制造业/工业方案 · 产业链图谱 · 大屏可视化 | 制造业/各行业方案 · 业务全景图 · 场景对比 · 大屏方案汇报 |

# D'设计（D'Design Studio）

设计审美专家套件：10 个技能覆盖「快速出画面」与「提质感、去 AI 味」两条线。快速出画面：anidoodle 手绘代码动效（32 风格）、papercraft 立体折纸场景、Excalidraw 手绘分镜、mg-styles-15 十五种 MG 动效风格（完整提示词已打包）、Lottie 网页动画；提质感：rembg 抠图 + Real-ESRGAN 超分修复、Hallmark + unslop 界面去 AI 味（上游技能全文打包）、humanizer-zh 中文文案去 AI 味、68 品牌离线 DESIGN.md + Open Design 151 设计系统、PPT 高级感内容页图（general-ppt 与 zhu-style-ppt 合并，锁定 Prompt 段原文保留）。

> 声明：本套件聚合的开源项目各自保留原许可（Apache-2.0 / MIT / BSD-3-Clause / CC-BY-4.0）；基于 unslop 的成果分发须署名 Damir Sokolovsky (@heydamir) 并链接原仓库。生成式图像不用于仿制官方 logo；商用交付注意模型权重许可（如 rembg 默认 bria-rmbg 商用需付费协议）。

## 适用角色

- **售前/方案顾问** — 企业品牌风 PPT 页面图、Call High 四主题、客户拜访视觉材料
- **设计/前端** — 品牌设计系统落地、界面去 AI 味重设计、网页动效与 Lottie
- **内容/市场** — 手绘插画与循环动画、MG 风格短片、折纸场景视频、文案去 AI 味

## 快速命令

| 命令 | 说明 |
|---|---|
| `/design-router` | 不知道用哪个就喊它，按需求路由 |
| `/handdrawn-motion` | 手绘插画/循环/短片（anidoodle，按需装引擎） |
| `/papercraft-scene` | 折纸世界/游戏/动画（按需装引擎） |
| `/sketch-storyboard` | 手绘风流程图/分镜（Excalidraw JSON/Mermaid→PNG） |
| `/mg-motion-styles` | 15 种 MG 风格提示词出片（提示词离线可用） |
| `/lottie-motion` | 动效原则咨询 + AE→JSON→网页 |
| `/image-restoration` | 抠图 / 超分修复 |
| `/anti-slop-design` | 界面/文案去 AI 味（审计→方向→逐轮改） |
| `/brand-design-systems` | 像 Stripe/Apple/Linear… 的 UI |
| `/ppt-page-image` | 2752×1536 高级感 PPT 内容页图 |

## 技能清单

| 技能 | 内容与来源 |
|---|---|
| design-router | 套件入口路由 + 全套件真实性红线 |
| handdrawn-motion | anidoodle（alexgreensh/anidoodle，Apache-2.0）：32 风格代码绘画、确定性渲染、代码配乐；引擎按需镜像安装 |
| papercraft-scene | papercraft（xikhar/papercraft，MIT）：纸材质/铰链/移轴镜头/纸声全套 lib 与模板；按需安装 |
| sketch-storyboard | Excalidraw（MIT）：.excalidraw JSON 直写 + Mermaid 转换 + 官方 CLI 渲染 |
| mg-motion-styles | mg-styles-15（MIT）：15 完整提示词 + template + rubric 已打包；渲染管线按需拉取 |
| lottie-motion | lottie-web（airbnb，MIT）+ 原 web-animation-design 技能全文并入 |
| image-restoration | rembg（MIT）+ Real-ESRGAN（BSD-3-Clause）：模型选择/边缘模式/商用许可注意 |
| anti-slop-design | Hallmark（Nutlope/hallmark，MIT，全文打包）+ unslop（heydamir/unslop，CC-BY-4.0，全文打包）+ 原 humanizer-zh 全文并入 |
| brand-design-systems | 原 design-md 68 品牌模板全文并入 + Open Design（nexu-io/open-design，Apache-2.0）工作站指引 |
| ppt-page-image | 原 general-ppt + zhu-style-ppt 合并，双模式，锁定 Prompt 段一字未改 |

## 合并记录（2026-12-19）

以下 5 个独立技能已并入本套件，原件移入回收站（可恢复）：general-ppt、zhu-style-ppt → ppt-page-image；design-md → brand-design-systems；web-animation-design → lottie-motion；humanizer-zh → anti-slop-design。

## 上游仓库核验

10 个仓库全部于 2026-12-19 逐一访问核验真实存在；本机直连 GitHub 超时，安装命令统一走 gh-proxy.com 镜像。
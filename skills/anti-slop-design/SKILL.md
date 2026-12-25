---
name: anti-slop-design
version: 1.0.0
description: Remove the AI-generated look from interfaces and copy. Bundles the real upstream Hallmark (Nutlope/hallmark, 50 themes + sloplint gates) and unslop (heydamir/unslop, audit + redline passes) skills, plus humanizer-zh for Chinese copy. Redesign existing UI, build new pages that refuse to look AI-made, or de-slop text.
name_en: Anti-AI-Slop Design
name_zh: 去AI味设计
description_en: De-slop UI and copy: Hallmark (new builds, themes, browser lint gates) + unslop (audit & redesign passes) + humanizer-zh (Chinese text), bundled verbatim from upstream.
description_zh: 视觉+文案双去 AI 味：Hallmark（50 主题新建页面+浏览器实测门禁）、unslop（现有界面审计+逐轮重设计）、humanizer-zh（中文文案 24 种 AI 痕迹改写）；上游真实技能全文打包。
user-invocable: true
argument-hint: Page path / URL / text + goal (audit / redesign / build)
argument-hint-en: Page path / URL / text + goal (audit / redesign / build)
argument-hint-zh: 页面路径/URL/文本 + 目标（审计/重设计/新建）
---

# 去 AI 味设计 · Hallmark + unslop + humanizer-zh

三个来源合并（上游均已核验真实，技能内容原样打包在 references/）：

| 来源 | 许可 | 用途 |
|---|---|---|
| Hallmark `https://github.com/Nutlope/hallmark`（Together AI，约 71.3k stars） | MIT | 新建「拒绝 AI 脸」页面；50 主题材质；sloplint 浏览器门禁 |
| unslop `https://github.com/heydamir/unslop`（Damir Sokolovsky @heydamir，约 31.6k stars） | CC-BY-4.0（**须署名并链接原仓库**） | 现有界面审计 + 设计师红笔式逐轮重设计 |
| humanizer-zh（原独立技能，全文并入） | — | 中文文案 24 种 AI 痕迹识别与改写 |

## 路由

- **现有界面/线上页面 AI 味重** → unslop 路径：读 [references/unslop/SKILL.md](references/unslop/SKILL.md) 并照做。流程：Audit（列出所有 slop 信号及位置：紫渐变、发光、emoji 标签、喊叫式文案、间距不均）→ Direction（从产品本身定性格/世界/色彩时刻/签名细节）→ Passes（间距→颜色→图标→文案→字体→布局→细节→视觉→动效，按序）。先审计提案再动手；界面本来就好就直说，只给小修建议。
- **新建页面/落地页/仪表盘** → Hallmark 路径：读 [references/hallmark/SKILL.md](references/hallmark/SKILL.md) 并照做。要点：pre-flight 读项目与真实素材（不编造事实/数字）；`node scripts/theme.mjs deal` 发三张主题牌（50 种材质，每份 ≤8KB，一次只读一份）；hero 单独建、冷审后再建整页；`node scripts/sloplint.mjs <file> --render` 在 8 个宽度实测（对比度/焦点/reduced-motion/手机布局是永不发布的 Floor）；新上下文评审收尾。要完全定制就说 custom（弃主题，只留门禁+方向）。
- **重设计但保内容/接线** → Hallmark redesign：`sloplint --before` 先记录全部链接/字段/处理器/标题，`--kept` 校验一个不丢；只改风格说 keep the layout，只去痕迹说 polish。只出报告不动手 → audit。
- **中文文案 AI 味** → 读 [references/humanizer-zh.md](references/humanizer-zh.md) 并照做（内容/语言/风格/交流四类模式扫描→改写与灵魂注入→质量验收评分）。
- 视觉+文案一起改：先 unslop/Hallmark 改界面，文案轮用 humanizer-zh 规则。

## 执行适配（本环境）

- 上游技能按 Claude Code 编写；在本环境用等价工具执行：文件读写、bash（node 脚本）、浏览器自动化截图。
- Hallmark 浏览器检查需 Node ≥18 与 Chrome（`npm i -g puppeteer-core`）；缺浏览器时静态检查仍可跑，如实说明降级。
- unslop 线上站点快照/故事视频需 Playwright + ffmpeg；付费图像生成必须先给用户看提示词并征得同意。
- Hallmark 照片库只用开放许可图片并在页面署名（不用 Unsplash/Pexels/Pixabay）。

## 规则

1. 先审计后动手，方向提案给用户确认再改（对客页面尤其如此）。
2. 不编造事实、数字、评价；素材缺失就向用户要。
3. 改用户现有文件前先备份；重设计必须保住原有内容与交互接线。
4. 分发或展示基于 unslop 的成果时署名 Damir Sokolovsky (@heydamir) 并链接原仓库（CC-BY-4.0 要求）。
5. 与用户「反 AI 味」文风规则一致：结论直给、少堆形容词排比、不滥用破折号；该规则约束 deck/书面文案，不约束用户本人逐字稿口吻。
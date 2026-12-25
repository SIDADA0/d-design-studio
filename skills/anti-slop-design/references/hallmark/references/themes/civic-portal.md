---
name: Civic Portal
slug: civic-portal
genre: modern-minimal
paper: light 100 0
display: grotesk-sans Microsoft YaHei / PingFang SC / Noto Sans SC
accent: cool 245
posture: restrained
keywords: single window, civic portal, government, trade, customs, declaration, enterprise workbench, side navigation, tabs, form, list, compliance, 政务, 单一窗口, 国际贸易, 海关, 报关, 申报, 企业后台, 公共服务, 办事大厅
material: solid government-blue top bar, slate blue-grey dark sidebar with chevron menu groups, light tab strip with dark active tab, white content canvas, thin blue title rule, flat light-grey list rows, no gradients, no shadows
photo: none (pure structured UI)
pictured: Single-Window Operation Guide Workbench
---

# Civic Portal（政务与公共服务单窗风）

面向国际贸易单一窗口、政务办事大厅、企业合规申报等「左侧功能树 + 多标签页工作台」类系统的视觉规范。风格来源是对真实单窗类界面的结构观察：**实心政务蓝顶栏、灰蓝深色侧栏、浅灰标签页条、白色内容区、蓝色竖条小标题、扁平灰底列表行**。全程无渐变、无阴影、无大圆角，信息密度高、层级靠色块而不是装饰。

> 本规范只提取版式与配色结构，不包含任何政府机构标识、徽章或具体平台名称，使用时请换成你自己的产品名与图标。

## Tokens

```css
:root {
  /* 骨架色（取自真实界面采样） */
  --color-topbar: #00599c;          /* 顶栏：实心政务蓝 */
  --color-sidebar: #4e5467;         /* 侧栏：灰蓝深色 */
  --color-sidebar-hover: #3a414e;   /* 侧栏悬停 / 激活标签深色 */
  --color-sidebar-ink: #ffffff;
  --color-sidebar-muted: #c9cedb;

  /* 内容区 */
  --color-canvas: #ffffff;
  --color-tabstrip: #f0f3f3;        /* 标签页条背景 */
  --color-row: #f9f9f9;             /* 列表行底色 */
  --color-row-hover: #eef5fa;       /* 列表行悬停 / 选中 */
  --color-title-rule: #3498db;      /* 页面标题下划线 */
  --color-section-bar: #00599c;     /* 小标题左侧竖条 */

  /* 文字与交互 */
  --color-ink: #1f2329;
  --color-ink-2: #4e5969;
  --color-muted: #86909c;
  --color-link: #00599c;
  --color-chip: #337ab0;            /* 顶栏用户标签 */

  /* 业务状态色（表格/徽章用，严禁混用） */
  --color-status-pass: #16a34a;
  --color-status-review: #00599c;
  --color-status-warn: #d97706;
  --color-status-error: #dc2626;

  --font-body: "Microsoft YaHei", "PingFang SC", "Noto Sans SC", system-ui, sans-serif;
  --font-mono: "JetBrains Mono", Consolas, monospace;
  --radius: 2px;                    /* 全局仅 0–4px */
  --topbar-h: 70px; --sidebar-w: 252px; --tabstrip-h: 46px; --row-h: 50px;
}
```

## Layout

1. **顶栏（约 70px，实心 `#00599c`）**：左为「应用」菜单按钮 + 系统标识 + 竖线分隔 + 当前模块名（白色大字）；右为客服/消息图标、操作员身份、企业名称与有效期、退出图标。
2. **侧栏（约 252px，`#4e5467`）**：白字菜单，每项右侧 `‹` 折叠箭头；分组标题在顶部带 `⌄`；无分割线，项间距靠 ~39px 行高；悬停加深为 `#3a414e`。
3. **标签页条（约 46px，`#f0f3f3`）**：左侧折叠按钮与翻页箭头，「工作台」为固定标签，激活标签使用深色底 `#3a414e` 白字，其余标签白底灰字并带关闭图标；右侧「关闭操作」。
4. **内容区（白底，内边距约 36px）**：
   - 页面标题（加粗 22px）下带 2px `#3498db` 横线。
   - 小标题：左侧 4px `#00599c` 竖条 + 加粗蓝字 16px。
   - 列表行：`#f9f9f9` 底、高 50px、行间 14px 间隙、无边框；悬停/选中 `#eef5fa`。
5. **数据表格**：沿用同一配色，表头 `#f0f3f3`，行 1px `#e5eaf2` 底线，单号/金额/HS 编码启用 `font-variant-numeric: tabular-nums`，金额右对齐。

## Anti-Patterns

- 禁止渐变、毛玻璃、投影卡片、大圆角（>4px）和霓虹色。
- 侧栏不得改成白底；顶栏不得做成半透明或渐变。
- 禁止使用任何政府/机构徽标与平台注册名称。

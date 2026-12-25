---
name: Civic Portal
slug: civic-portal
genre: modern-minimal
paper: light 96.5 245
display: grotesk-sans PingFang SC / Noto Sans SC / Inter
accent: cool 248
posture: restrained
keywords: single window, civic portal, government, trade, customs, declaration, enterprise workbench, form, high-density table, compliance, workflow, 政务, 单一窗口, 国际贸易, 海关, 报关, 申报, 企业后台, 公共服务
material: institutional deep navy top bar, crisp white work surfaces on cool light-grey canvas, 1px hairline borders, tabular numerals for declaration IDs and HS codes, semantic status badges without gradients
photo: none (pure structured UI & data workbench)
pictured: Single-Window Trade & Civic Workbench
---

# Civic Portal（政务与公共服务单窗风）

面向国际贸易单一窗口、政务办事大厅、企业合规申报与高密度业务工作台的标准化视觉规范。以**深海政务蓝顶栏 + 极浅冷灰底 + 纯白表单/表格卡片 + 1px 秩序分割线**为核心语言，零消费级装饰，强调首屏信息密度、字段扫描效率、单据状态一眼可辨与长期办公护眼体验。

## Tokens

```css
:root {
  /* 画布与表面 */
  --color-paper: #f3f5f9;
  --color-surface: #ffffff;
  --color-surface-subtle: #f8fafc;
  --color-surface-hover: #eef4ff;

  /* 政务主色与交互蓝 */
  --color-nav-bg: #0b4f9c;
  --color-nav-deep: #083b75;
  --color-accent: #165dff;
  --color-accent-hover: #0e42d2;
  --color-accent-wash: #e8f1ff;

  /* 文字与边框 */
  --color-ink: #1d2129;
  --color-ink-2: #4e5969;
  --color-muted: #86909c;
  --color-rule: #d8e0eb;
  --color-rule-subtle: #e5eaf2;

  /* 业务语义状态色（严禁混用） */
  --color-status-pass: #16a34a;      /* 放行 / 已审结 */
  --color-status-pass-bg: #ecfdf3;
  --color-status-review: #165dff;    /* 申报中 / 待审 */
  --color-status-review-bg: #e8f1ff;
  --color-status-warn: #d97706;      /* 查验 / 补正 */
  --color-status-warn-bg: #fff7e6;
  --color-status-error: #dc2626;     /* 退单 / 布控异常 */
  --color-status-error-bg: #fef2f2;

  /* 字体与圆角 */
  --font-display: "PingFang SC", "Noto Sans SC", "Microsoft YaHei", "Inter", system-ui, sans-serif;
  --font-body: "PingFang SC", "Noto Sans SC", "Microsoft YaHei", "Inter", system-ui, sans-serif;
  --font-mono: "JetBrains Mono", "SF Mono", Consolas, monospace;
  --radius-card: 4px;
  --radius-input: 3px;
  --radius-badge: 2px;
  --shadow-card: 0 1px 2px rgba(11, 79, 156, 0.05);
}
```

## Layout & Density

1. **经典单窗骨架**：
   - 顶部通栏（52–56px）：深政务蓝 `#0b4f9c`，左侧为系统标识与主导航入口，右侧为企业/操作员身份与消息通知。
   - 左侧功能树（200–220px，白底 + 右侧 1px 灰线）：支持折叠，选中态使用 `#e8f1ff` 浅蓝底 + 左侧 3px `#165dff` 指示条。
   - 主工作区（`#f3f5f9` 画布，内边距 16px）：依次为「面包屑/操作栏 → 关键指标概览（3–4 卡片）→ 紧凑查询表单 → 高密度业务数据表」。
2. **高密度表格与表单规范**：
   - 表头高度 38px，浅蓝灰底 `#f4f7fb`，加粗 13px；数据行高 36–40px，支持斑马纹或 1px 细底线。
   - 单号、报关单号、HS 编码、金额、日期一律强制启用 `font-variant-numeric: tabular-nums`（等宽数字对齐），金额右对齐，状态徽章居中。
   - 表单采用 3–4 列网格紧凑排布，输入框高度 32px，圆角 3px，边框 `#d8e0eb`，聚焦态 `#165dff`。

## Anti-Patterns（禁用清单）

- 禁止使用大面积渐变背景、紫粉 AI 霓虹色、毛玻璃（backdrop-blur）或大圆角（> 8px）。
- 禁止在数据表格中使用重阴影浮层卡片替代清晰 1px 表格线。
- 禁止用低对比度浅灰文字呈现关键单号、税额与审核状态。

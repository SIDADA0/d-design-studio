---
name: lottie-motion
version: 1.0.0
description: Web motion design principles (easing, duration, springs, Framer Motion patterns — merged from web-animation-design) plus Lottie integration (airbnb/lottie-web): render After Effects animations exported as JSON via Bodymovin on web/mobile.
name_en: Web Motion & Lottie
name_zh: 网页动画
description_en: Motion design principles + Lottie (AE→JSON) integration for web and mobile; merged from the former web-animation-design skill.
description_zh: 网页动效原则（缓动/时长/弹簧/可中断性，原 web-animation-design 技能全文并入）+ Lottie 落地：AE 动画经 Bodymovin 导出 JSON，在网页/移动端原生渲染。
user-invocable: true
argument-hint: Animation question or Lottie JSON / AE export
argument-hint-en: Animation question or Lottie JSON / AE export
argument-hint-zh: 动效问题，或 Lottie JSON / AE 导出文件
---

# 网页动画 · 动效原则 + Lottie

两个来源合并：
1. **动效原则**（原独立技能 web-animation-design，全文保留）：[web-animation-design.md](references/web-animation-design/web-animation-design.md) + [PRACTICAL-TIPS.md](references/web-animation-design/PRACTICAL-TIPS.md)。缓动蓝图（ease-out 为主、linear 避免）、时长指南、何时该动、弹簧配置、Framer Motion layout/AnimatePresence 模式、可中断性、reduced-motion 无障碍。**注意其 Creative Pack 标记：原则用于评审与实现，不自动套用到所有页面。**
2. **Lottie**（已核验真实）：`https://github.com/airbnb/lottie-web`（MIT，约 33.2k stars）。AE 动画经 Bodymovin 插件导出 JSON，Web/Android/iOS/React Native 原生渲染，设计师交付动画不再需要工程师手写复刻。

## 路由

- 问「怎么动才自然/用什么缓动/动多久/弹簧参数」→ 读动效原则参考，按其 Review Format 回答。
- 问「AE 动画上网页/小程序/H5」→ 走下方 Lottie 流程。
- 要「代码生成的 MG 风格片」→ 转 mg-motion-styles；「手绘循环」→ 转 handdrawn-motion。

## Lottie 流程

### 1. AE 侧导出
- 安装 Bodymovin 插件（aescripts.com/bodymovin/ 或 Adobe Exchange）；AE 首选项勾选 Allow Scripts to Write Files and Access Network。
- Window > Extensions > bodymovin → 选合成 → Render → 得到 JSON（含图片/AI 层时另有 images 目录；建议先右键 Create shapes from Vector Layers 转矢量）。

### 2. Web 侧播放

```bash
npm install lottie-web
```

```js
import lottie from 'lottie-web';
const anim = lottie.loadAnimation({
  container: element,      // DOM 容器
  renderer: 'svg',         // svg / canvas / html
  loop: true, autoplay: true,
  path: 'data.json',       // 或 animationData 直接传对象
});
```

控制：`play/pause/stop/setSpeed/goToAndStop(v,isFrame)/playSegments/setDirection/destroy`；事件：`complete/loopComplete/enterFrame/segmentStart/data_ready/data_failed`。

### 3. 已知坑（上游 README 实测口径）
- Safari 遮罩丢失：页面用了 `<base>` 标签时，加载前调 `lottie.setLocationHref(locationHref)`。
- 含 repeater 的动画多次 loadAnimation 同一对象前要深克隆 animationData。
- 不支持：图像序列、视频、音频、负向图层拉伸。
- 性能：生产环境 gzip JSON 与播放器；低端设备 `lottie.setQuality('medium'|'low')`；canvas 渲染自管清屏。
- 静态海报帧：渲染后截取任意帧 SVG，过 SVGO 优化再用。

## 规则

- 动效服务于内容：先按原则参考判断「该不该动」，再选实现。
- 尊重 prefers-reduced-motion；交互动画必须可中断。
- 交付 HTML demo 存工作区输出目录并走文件交付；浏览器实测后再报完成。
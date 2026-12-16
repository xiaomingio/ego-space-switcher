# 文档索引

当前行为、流程、设计原因和验收条件统一维护在 Spec。文件序号按推荐阅读顺序及功能分组排列，历史演变可通过 Git 查阅。

| 序号 | 主题 | 文档 |
| --- | --- | --- |
| 00 | 读取、切换、同步及并发保护总览 | [Space 流程](specs/00-space-flow.md) |
| 10 | SDK 数据、ID 与后台刷新 | [列表读取](specs/10-profile-space-data.md) |
| 11 | Profile 分组、折叠、排序、新建和关闭入口 | [列表交互](specs/11-profile-space-list.md) |
| 12 | 当前 Space 识别、高亮与降级 | [当前 Space 识别](specs/12-current-space.md) |
| 13 | 卡片定位、Index 回退、重试与完成确认 | [Space 切换](specs/13-space-switching.md) |
| 14 | 关闭前切换、批量关闭与空白 Space | [Space 关闭](specs/14-space-closing.md) |
| 20 | 宽度、高度、字体与顶部内容 | [浮层外观](specs/20-panel-appearance.md) |
| 21 | 显示时机、多窗口、跟随与自动留位 | [窗口跟随](specs/21-window-following.md) |
| 22 | 激活浮动防闪烁、失活降级避免遮挡 | [浮层窗口层级](specs/22-panel-window-order.md) |
| 30 | 菜单入口与操作 | [应用菜单](specs/30-app-menu.md) |

各 Spec 的验收清单描述目标行为，不等于每个场景均已完成实机验证。

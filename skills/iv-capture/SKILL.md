---
name: iv-capture
description: 把当前面试学习讨论快速保存到 interview-prep 知识库。当用户说“把这个记入知识库”、“保存这个知识点”、“/iv-capture”、“iv capture”、“这个以后面试会用到”、“记录到面试项目”、“quick capture”时使用。判断内容类型，写入 projects/interview-prep、全局 concepts/references 或 _raw，并登记需要复习的条目。
---

# iv-capture —— 快速捕获到面试知识库

用于把当前对话中有长期价值的内容保存下来。它比 `/iv-done` 更轻量：如果内容还不完整，可以先保存为 raw；如果已经结构清楚，则整理为正式笔记。

## 数据位置

```bash
DIR="${INTERVIEW_DATA_DIR:-$PWD/projects/interview-prep}"
VAULT="$PWD"
```

默认写入位置：

| 内容类型 | 写入位置 |
|---|---|
| 算法题/模板 | `$DIR/algorithms/` 或 `$VAULT/concepts/` |
| 搜广推概念 | `$DIR/rec-sys/` 或 `$VAULT/concepts/` |
| 外部资料摘要 | `$VAULT/references/` |
| 简历项目素材 | `$DIR/resume/` |
| mock/问答片段 | `$DIR/mock/` |
| 不成熟临时内容 | `$VAULT/_raw/` |

## 执行步骤

1. 判断内容类型：algorithm、rec-sys、resume、mock、reference、raw。
2. 搜索当前 vault 是否已有同名或近义页面，避免重复创建。
3. 如果已有页面：追加「面试补充」或「常见追问」段落。
4. 如果没有页面且内容成熟：按对应模板创建正式笔记。
5. 如果内容不完整：写入 `_raw/YYYY-MM-DD-面试捕获-主题.md`。
6. 如果值得复习：追加到 `$DIR/_复习表.md`，首次阶段 0，+3 天复习。
7. 输出保存路径和下一步建议。

## 成熟度判断

可以直接建正式页的内容：

- 有明确主题。
- 能总结一句话本质。
- 至少有 2-3 个可复用要点。
- 对面试表达有价值。

应该先放 `_raw/` 的内容：

- 只是零散片段。
- 还没有明确结论。
- 用户只是说“先记一下”。
- 需要后续补资料或验证。

## 笔记要求

正式页至少包含：

- 一句话本质
- 面试可讲版本
- 常见追问
- 易错点 / 风险点
- 相关页面 wikilinks

临时 raw 页至少包含：

- 原始内容摘要
- 为什么值得保存
- 后续整理方向
- 来源：当前对话

## 输出格式

```text
✅ 已保存到面试知识库

- 类型：<algorithm/rec-sys/resume/mock/raw>
- 路径：<文件路径>
- 是否登记复习：<是/否；日期>
- 建议下一步：<用 /iv-done 深挖 或 /iv-review 复习>
```

## 与 wiki skills 的关系

如果用户明确要求“快速保存原始内容”，可以采用 `_raw/` 捕获风格；如果要求“整理成正式知识页”，则写入 `concepts/` 或项目子目录。保存后建议后续运行 cross-linker 补齐链接。

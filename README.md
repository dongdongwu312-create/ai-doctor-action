# AI Doctor — GitHub Action

<p align="center">
  <img src="https://img.shields.io/badge/Action-AI%20Doctor-blue?logo=github" alt="AI Doctor Action">
  <img src="https://img.shields.io/badge/python-3.10%2B-blue" alt="Python 3.10+">
</p>

在 CI/CD 流水线中自动检查 AI Agent 的健康状况，发现漏洞与风险。

## 使用场景

- **PR 检查** — 每次 Pull Request 自动扫描 Agent 配置，拦截有问题的变更
- **定时巡检** — 定时运行诊断，追踪 Agent 健康变化趋势
- **上线前检查** — 部署前确保 Agent 配置符合安全规范

## 使用方法

```yaml
name: Agent Health Check
on: [push, pull_request]
jobs:
  check:
    runs-on: ubuntu-latest
    steps:
      - uses: actions/checkout@v4
      - uses: dongdongwu312-create/ai-doctor-action@v1
        with:
          target: .
```

## 输入参数

| 参数 | 说明 | 默认值 |
|:-----|:-----|:-------|
| `target` | 要扫描的路径（相对于仓库根目录） | `.` |
| `json` | JSON 格式输出 | `false` |

## 输出参数

| 参数 | 说明 |
|:-----|:------|
| `score` | 综合健康评分（0-100） |
| `critical-count` | 高风险问题数 |
| `high-count` | 中风险问题数 |

## 诊断维度

| 维度 | 检查内容 |
|:-----|:---------|
| Prompt | 角色定义、目标边界、注入防护 |
| 工具 | 单一职责、命名规范、数量合理 |
| 安全 | 动作边界、沙盒机制、审批节点 |
| 记忆 | 是否必要、是否过度设计 |
| 逻辑 | 目标一致性、工作流简洁性 |
| 运行时 | 幻觉级联、输出漂移、无限循环等 10 类风险 |

## 支持平台

Codex Skill、Anthropic/Claude、OpenAI、Ollama、CrewAI、LangChain、Dify、AutoGen、Coze、Vertex AI

## License

MIT

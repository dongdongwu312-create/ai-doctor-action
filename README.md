# AI Doctor GitHub Action

> 在 CI/CD 流水线中自动检查 AI Agent 的健康状况

```yaml
- uses: dongdongwu312-create/ai-doctor-action@v1
  with:
    target: .
    json: false
```

## 输入

| 参数 | 说明 | 默认值 |
|:-----|:-----|:-------|
| `target` | 要扫描的路径 | `.` |
| `json` | JSON 格式输出 | `false` |

## 输出

| 参数 | 说明 |
|:-----|:-----|
| `score` | 综合健康评分 |
| `critical-count` | 高风险问题数 |
| `high-count` | 中风险问题数 |

## 示例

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

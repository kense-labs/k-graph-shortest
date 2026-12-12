# 最短路径接口草案

建议导入名为 `graph_shortest`。以下为讨论用伪签名，未承诺 K ABI。

```text
shortest_path(input, options) -> Result
shortest_diagnostic(error) -> Diagnostic
```

| 契约 | 含义 |
| --- | --- |
| 输入 | 节点边集与参数，首个夹具使用「为最短路径构造最小有效节点边集与参数，调用 shortest_path。对照组覆盖单节点、非连通图和环」 |
| 成功 | 返回图结构或计算结果，可按[验收用例](ACCEPTANCE.md)复核 |
| 失败 | 保留错误分类和出错上下文。不存在的节点返回明确诊断 |
| 生命周期 | 调用方持有输入。跨调用保存的数据须显式复制或转移所有权 |

# k-graph-shortest

K0765 · 最短路径 · **v0.1.1** · K `>=0.8.5` · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

非负权有向图 Dijkstra 最短路径引擎，拒绝负权边或越界节点，不可达返回明确标记。

## 架构与安装

根门面 [`graph_shortest.k`](graph_shortest.k) 暴露公开类型与 API，核心实现隔离在 [`internal/`](internal/) 目录。

在消费项目运行以下命令安装并锁定兼容版本，随后在源码中 `import graph_shortest;`：

```sh
k add kense-labs/k-graph-shortest --version "^0.1.1"
k lock
k audit
```

## 本地验证与版本演进

[实现](graph_shortest.k) · [端到端测试](tests/e2e.k) · [形式化验证与反例](verification/README.md) · [变更日志](CHANGELOG.md)

```sh
k task ci
# 或分步执行：
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
k publish --dry-run
```

验证域：终点 0..3、直达/中转边权组合与负权校验共 36 组最短路径计算。

[设计](DESIGN.md)、[接口草案](API.md)与[验收规划](ACCEPTANCE.md)保留立项约定；版本演进遵循 [SemVer 2.0.0](https://github.com/kense-labs/kense/blob/main/ecosystem/VERSIONING.md)。

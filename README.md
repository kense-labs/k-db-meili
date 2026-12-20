# k-db-meili

K0659 · 即时搜索接口 · **v0.1.0** · K `>=0.8.5` · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

Meilisearch 即时前缀容错搜索器，按查询前缀长度统计失配字符数并在 max_typos(0..2) 容差内返回命中数。

## 架构与安装

根门面 [`db_meili.k`](db_meili.k) 暴露公开类型与 API，核心实现隔离在 [`internal/`](internal/) 目录。

在消费项目运行以下命令安装并锁定兼容版本，随后在源码中 `import db_meili;`：

```sh
k add kense-labs/k-db-meili --version "^0.1.0"
k lock
k audit
```

## 本地验证与版本演进

[实现](db_meili.k) · [端到端测试](tests/e2e.k) · [形式化验证与反例](verification/README.md) · [变更日志](CHANGELOG.md)

```sh
k task ci
# 或分步执行：
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
k publish --dry-run
```

验证域：max_typos 0..3 与 9 组精确/1错/2错/空查询串共 36 组即时检索。

[设计](DESIGN.md)、[接口草案](API.md)与[验收规划](ACCEPTANCE.md)保留立项约定；版本演进遵循 [SemVer 2.0.0](https://github.com/kense-labs/kense/blob/main/ecosystem/VERSIONING.md)。

# k-binaryfmt-symbols

K1167 · 导出符号清单 · **v0.1.1** · K `>=0.8.5` · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

导出符号清单统计器，校验每个符号表条目的字符串偏移与节索引不越界，仅汇总全局已定义导出符号。

## 架构与安装

根门面 [`binaryfmt_symbols.k`](binaryfmt_symbols.k) 暴露公开类型与 API，核心实现隔离在 [`internal/`](internal/) 目录。

在消费项目运行以下命令安装并锁定兼容版本，随后在源码中 `import binaryfmt_symbols;`：

```sh
k add kense-labs/k-binaryfmt-symbols --version "^0.1.1"
k lock
k audit
```

## 本地验证与版本演进

[实现](binaryfmt_symbols.k) · [端到端测试](tests/e2e.k) · [形式化验证与反例](verification/README.md) · [变更日志](CHANGELOG.md)

```sh
k task ci
# 或分步执行：
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
k publish --dry-run
```

验证域：符号表项绑定标志、节索引与字符串表偏移边界共 32 组导出符号筛选。

[设计](DESIGN.md)、[接口草案](API.md)与[验收规划](ACCEPTANCE.md)保留立项约定；版本演进遵循 [SemVer 2.0.0](https://github.com/kense-labs/kense/blob/main/ecosystem/VERSIONING.md)。

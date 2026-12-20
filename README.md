# k-integration-drive

K0595 · 云盘文件接口 · **v0.1.0** · K `>=0.8.5` · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

云盘 files.list 分页列举：校验 pageSize 1..1000、空令牌末页终止判定及 429 配额退避。

## 架构与安装

根门面 [`integration_drive.k`](integration_drive.k) 暴露公开类型与 API，核心实现隔离在 [`internal/`](internal/) 目录。

在消费项目运行以下命令安装并锁定兼容版本，随后在源码中 `import integration_drive;`：

```sh
k add kense-labs/k-integration-drive --version "^0.1.0"
k lock
k audit
```

## 本地验证与版本演进

[实现](integration_drive.k) · [端到端测试](tests/e2e.k) · [形式化验证与反例](verification/README.md) · [变更日志](CHANGELOG.md)

```sh
k task ci
# 或分步执行：
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
k publish --dry-run
```

验证域：pageSize 边界 0..1001、当前页偏移与总数、空页/末页与 429 限流组合。

[设计](DESIGN.md)、[接口草案](API.md)与[验收规划](ACCEPTANCE.md)保留立项约定；版本演进遵循 [SemVer 2.0.0](https://github.com/kense-labs/kense/blob/main/ecosystem/VERSIONING.md)。

# k-crypto-pbkdf

K0330 · 传统密钥派生 · **v0.2.0** · K `>=0.8.5` · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

实现 https://www.rfc-editor.org/rfc/rfc8018 中的 PBKDF2-HMAC-SHA256，单次请求按 HMAC 调用次数限制工作量，支持可选预期值核对，释放后拒绝调用。使用实验性纯 K 后端，未接入外部审计后端。未验证时序或物理擦除，测试轮数只用于向量比对。

## 架构与安装

根门面 [`crypto_pbkdf.k`](crypto_pbkdf.k) 暴露公开类型与 API，核心实现隔离在 [`internal/`](internal/) 目录。

在消费项目运行以下命令安装并锁定兼容版本，随后在源码中 `import crypto_pbkdf;`：

```sh
k add kense-labs/k-crypto-pbkdf --version "^0.2.0"
k lock
k audit
```

## 本地验证与版本演进

[实现](crypto_pbkdf.k) · [端到端测试](tests/e2e.k) · [形式化验证与反例](verification/README.md) · [变更日志](CHANGELOG.md)

```sh
k task ci
# 或分步执行：
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
k publish --dry-run
```

验证域：空密码和含零字节密码、四档迭代次数、七种跨块长度和五档预算，以 hashlib.pbkdf2_hmac 固定值核对输出、错误类别与释放状态。另测 RFC 7914 第 11 节向量、4096 次迭代、单字节替换、失败与独立重放。

[设计](DESIGN.md)、[接口草案](API.md)与[验收规划](ACCEPTANCE.md)保留立项约定；版本演进遵循 [SemVer 2.0.0](https://github.com/kense-labs/kense/blob/main/ecosystem/VERSIONING.md)。

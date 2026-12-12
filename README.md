# k-crypto-pbkdf

K0330 · 传统密钥派生 · **实验性实现** · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

实现 https://www.rfc-editor.org/rfc/rfc8018 中的 PBKDF2-HMAC-SHA256，单次请求按 HMAC 调用次数限制工作量，支持可选预期值核对，释放后拒绝调用。使用实验性纯 K 后端，未接入外部审计后端。未验证时序或物理擦除，测试轮数只用于向量比对。

## 使用与验证

在消费项目运行 `k add kense-labs/k-crypto-pbkdf` 和 `k lock`，然后在源码中使用 `import crypto_pbkdf;`。

[实现](crypto_pbkdf.k) · [端到端示例](tests/e2e.k) · [验证记录与反例](verification/README.md)

~~~sh
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
~~~

空密码和含零字节密码、四档迭代次数、七种跨块长度和五档预算，以 hashlib.pbkdf2_hmac 固定值核对输出、错误类别与释放状态。另测 RFC 7914 第 11 节向量、4096 次迭代、单字节替换、失败与独立重放。

[设计](DESIGN.md)、[接口草案](API.md)和[验收规划](ACCEPTANCE.md)保留立项时的约定。已验证边界以当前证据为准。

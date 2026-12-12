# 有限域契约验证

- 实现提交 `6e57afede18aab9516c6ed4d772ab3a0ef901c02`，工具 `k v0.4.1-65-gaa152f5 (runtime ad0b647c1a57)`
- [端到端程序](../tests/e2e.k) 通过。验证范围为实现 https://www.rfc-editor.org/rfc/rfc8018 中的 PBKDF2-HMAC-SHA256，单次请求按 HMAC 调用次数限制工作量，支持可选预期值核对，释放后拒绝调用。使用实验性纯 K 后端，未接入外部审计后端。未验证时序或物理擦除，测试轮数只用于向量比对。
- [独立判据及枚举](model.k) 生成 280 个观察值，期望为真的有 110 个，为假的有 170 个。
- 输入边界为空密码和含零字节密码、四档迭代次数、七种跨块长度和五档预算，以 hashlib.pbkdf2_hmac 固定值核对输出、错误类别与释放状态。另测 RFC 7914 第 11 节向量、4096 次迭代、单字节替换、失败与独立重放。
- 契约文件 SHA-256 为 `889113404b97f922eb4c9b93f1677b27bd2fa7810b02fdf81f222b59fdd5587d`。

## 结果

```text
states: 559 generated, 280 distinct, 0 left on queue, depth 2
actions (times enabled): Done=279 Evaluate=279
VERDICT: PASS
states: 561 generated, 281 distinct, 0 left on queue, depth 2
actions (times enabled): Done=280 Evaluate=280
VERDICT: PASS
```

TLC 穷举前 N−1 和全部 N 个观察值。每个编号由 K 测试程序的循环确定。每行包含编号、独立预期、实际判定与后置条件。模型校验判定相符且后置条件成立。检查对象是实际 K 代码在有限域内的结果表，不覆盖未枚举输入、真实并发交错、编译器正确性或外部服务行为。

## 反例

在临时副本把 `blocks > key.budget / rounds` 改为 `blocks >= key.budget / rounds` 后，第 40 号观察值出现反例。预期 1，实际 0，后置条件 0。模型中反转 Observed 判断也触发 ContractHolds 违规。原始源码未被更改。

## 复核

运行 `k run tests/e2e.k` 和 `k run verification/model.k`。正式复核使用 kense 主仓库的 [验证脚本](https://github.com/kense-labs/kense/blob/main/ecosystem/verify.py) 和 dmoka/skills 的 model-check-design 工具。

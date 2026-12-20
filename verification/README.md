# 有限域契约验证

- 实现提交 `d3cfba1609932e838e49ffde2ea1d8c009539a9a`，工具 `k v0.8.5 (runtime 05df1a2ae2ee)`
- [端到端程序](../tests/e2e.k) 通过。验证范围为共轭 Beta-Binomial 贝叶斯后验更新器，计算后验超参数、后验均值与方差并校验先验正性与试验边界。
- [独立判据及枚举](model.k) 生成 15 个观察值，期望为真的有 8 个，为假的有 7 个。
- 输入边界为先验参数 alpha/beta、试验数 n 与成功数 k 共 32 组状态。
- 契约文件 SHA-256 为 `9abce5401c48862da421423653c86dc6cce8ac2a3a5de2c42a0f89f1009ad144`。

## 结果

```text
states: 29 generated, 15 distinct, 0 left on queue, depth 2
actions (times enabled): Done=14 Evaluate=14
VERDICT: PASS
states: 31 generated, 16 distinct, 0 left on queue, depth 2
actions (times enabled): Done=15 Evaluate=15
VERDICT: PASS
```

TLC 穷举前 N−1 和全部 N 个观察值。每个编号由 K 测试程序的循环确定。每行包含编号、独立预期、实际判定与后置条件。模型校验判定相符且后置条件成立。检查对象是实际 K 代码在有限域内的结果表，不覆盖未枚举输入、真实并发交错、编译器正确性或外部服务行为。

## 反例

在临时副本把 `    if alpha <= 0.0 || beta <= 0.0 || trials < 0 || successes < 0 || successes > trials {` 改为 `    if alpha <= 0.0 || beta <= 0.0 || trials < 0 || successes < 0 || successes >= trials {` 后，第 8 号观察值出现反例。预期 1，实际 0，后置条件 0。模型中反转 Observed 判断也触发 ContractHolds 违规。原始源码未被更改。

## 复核

运行 `k run tests/e2e.k` 和 `k run verification/model.k`。正式复核使用 kense 主仓库的 [验证脚本](https://github.com/kense-labs/kense/blob/main/ecosystem/verify.py) 和 dmoka/skills 的 model-check-design 工具。

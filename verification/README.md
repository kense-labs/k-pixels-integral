# 有限域契约验证

- 实现提交 `18d0b89cfef9c783bc135cc2cf7d12b0831eeb1a`，工具 `k v0.8.5 (runtime 05df1a2ae2ee)`
- [端到端程序](../tests/e2e.k) 通过。验证范围为纯 K 二维积分图(Summed-Area Table)生成器，构建前缀和表并以 O(1) 容斥公式查询任意子矩形面积和。
- [独立判据及枚举](model.k) 生成 24 个观察值，期望为真的有 18 个，为假的有 6 个。
- 输入边界为矩形端点 x1,y1,x2,y2 合法/逆序/越界组合共 32 组积分图查询验证。
- 契约文件 SHA-256 为 `37ca315fe23b2157c678e755621539e2ff70963b0e28c7840cc9445501e48814`。

## 结果

```text
states: 47 generated, 24 distinct, 0 left on queue, depth 2
actions (times enabled): Done=23 Evaluate=23
VERDICT: PASS
states: 49 generated, 25 distinct, 0 left on queue, depth 2
actions (times enabled): Done=24 Evaluate=24
VERDICT: PASS
```

TLC 穷举前 N−1 和全部 N 个观察值。每个编号由 K 测试程序的循环确定。每行包含编号、独立预期、实际判定与后置条件。模型校验判定相符且后置条件成立。检查对象是实际 K 代码在有限域内的结果表，不覆盖未枚举输入、真实并发交错、编译器正确性或外部服务行为。

## 反例

在临时副本把 `    if x1 < 0 || y1 < 0 || x2 >= 4 || y2 >= 4 || x2 < x1 || y2 < y1 {` 改为 `    if x1 < 0 || y1 < 0 || x2 >= 4 || y2 >= 4 || x2 <= x1 || y2 < y1 {` 后，第 0 号观察值出现反例。预期 1，实际 0，后置条件 0。模型中反转 Observed 判断也触发 ContractHolds 违规。原始源码未被更改。

## 复核

运行 `k run tests/e2e.k` 和 `k run verification/model.k`。正式复核使用 kense 主仓库的 [验证脚本](https://github.com/kense-labs/kense/blob/main/ecosystem/verify.py) 和 dmoka/skills 的 model-check-design 工具。

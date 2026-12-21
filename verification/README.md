# 有限域契约验证

- 实现提交 `8e4b3accd6bbddb6011011a728354fe4bc75502e`，工具 `k v0.8.5 (runtime 05df1a2ae2ee)`
- [端到端程序](../tests/e2e.k) 通过。验证范围为CSS Grid 轨道尺寸解析引擎，将固定像素轨道与 fr 弹性轨道按容器可用空间和间隙精确分配，零尺寸视口拒绝非法坐标。
- [独立判据及枚举](model.k) 生成 48 个观察值，期望为真的有 26 个，为假的有 22 个。
- 输入边界为容器宽度、列间隙、固定轨宽与 fr 权重组合共 48 组网格轨道求解验证。
- 契约文件 SHA-256 为 `0478174e283d56b82714503d1afd41c4fb97d263d8e0a1890af556ff1c77314f`。

## 结果

```text
states: 95 generated, 48 distinct, 0 left on queue, depth 2
actions (times enabled): Done=47 Evaluate=47
VERDICT: PASS
states: 97 generated, 49 distinct, 0 left on queue, depth 2
actions (times enabled): Done=48 Evaluate=48
VERDICT: PASS
```

TLC 穷举前 N−1 和全部 N 个观察值。每个编号由 K 测试程序的循环确定。每行包含编号、独立预期、实际判定与后置条件。模型校验判定相符且后置条件成立。检查对象是实际 K 代码在有限域内的结果表，不覆盖未枚举输入、真实并发交错、编译器正确性或外部服务行为。

## 反例

在临时副本把 `    if usable < 0 {` 改为 `    if usable < -20 {` 后，第 14 号观察值出现反例。预期 0，实际 1，后置条件 0。模型中反转 Observed 判断也触发 ContractHolds 违规。原始源码未被更改。

## 复核

运行 `k run tests/e2e.k` 和 `k run verification/model.k`。正式复核使用 kense 主仓库的 [验证脚本](https://github.com/kense-labs/kense/blob/main/ecosystem/verify.py) 和 dmoka/skills 的 model-check-design 工具。

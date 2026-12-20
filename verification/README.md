# 有限域契约验证

- 实现提交 `c8f2f374146789566f0db9932276e2d0af5019f0`，工具 `k v0.8.5 (runtime 05df1a2ae2ee)`
- [端到端程序](../tests/e2e.k) 通过。验证范围为OpenStreetMap (OSM) 节点与道路拓扑解码器，校验节点正整数 ID、WGS84 坐标有效性以及 Way 节点引用完整性（拒绝悬空引用）。
- [独立判据及枚举](model.k) 生成 16 个观察值，期望为真的有 2 个，为假的有 14 个。
- 输入边界为合法节点/道路、悬空节点引用、重复/非法 ID 与越界坐标共 24 组 OSM 解码验证。
- 契约文件 SHA-256 为 `94e51d21582a9b3765535ee09775a17259a57cecb9c47c4a40f13675268af707`。

## 结果

```text
states: 31 generated, 16 distinct, 0 left on queue, depth 2
actions (times enabled): Done=15 Evaluate=15
VERDICT: PASS
states: 33 generated, 17 distinct, 0 left on queue, depth 2
actions (times enabled): Done=16 Evaluate=16
VERDICT: PASS
```

TLC 穷举前 N−1 和全部 N 个观察值。每个编号由 K 测试程序的循环确定。每行包含编号、独立预期、实际判定与后置条件。模型校验判定相符且后置条件成立。检查对象是实际 K 代码在有限域内的结果表，不覆盖未枚举输入、真实并发交错、编译器正确性或外部服务行为。

## 反例

在临时副本把 `        if !geo_osm_core::has_node(node_ids, node_count, way_refs[i]) {` 改为 `        if way_refs[i] < 0 {` 后，第 10 号观察值出现反例。预期 0，实际 1，后置条件 0。模型中反转 Observed 判断也触发 ContractHolds 违规。原始源码未被更改。

## 复核

运行 `k run tests/e2e.k` 和 `k run verification/model.k`。正式复核使用 kense 主仓库的 [验证脚本](https://github.com/kense-labs/kense/blob/main/ecosystem/verify.py) 和 dmoka/skills 的 model-check-design 工具。

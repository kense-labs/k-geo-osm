# k-geo-osm

K1818 · 开放地图数据 · **v0.1.0** · K `>=0.8.5` · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

OpenStreetMap (OSM) 节点与道路拓扑解码器，校验节点正整数 ID、WGS84 坐标有效性以及 Way 节点引用完整性（拒绝悬空引用）。

## 架构与安装

根门面 [`geo_osm.k`](geo_osm.k) 暴露公开类型与 API，核心实现隔离在 [`internal/`](internal/) 目录。

在消费项目运行以下命令安装并锁定兼容版本，随后在源码中 `import geo_osm;`：

```sh
k add kense-labs/k-geo-osm --version "^0.1.0"
k lock
k audit
```

## 本地验证与版本演进

[实现](geo_osm.k) · [端到端测试](tests/e2e.k) · [形式化验证与反例](verification/README.md) · [变更日志](CHANGELOG.md)

```sh
k task ci
# 或分步执行：
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
k publish --dry-run
```

验证域：合法节点/道路、悬空节点引用、重复/非法 ID 与越界坐标共 24 组 OSM 解码验证。

[设计](DESIGN.md)、[接口草案](API.md)与[验收规划](ACCEPTANCE.md)保留立项约定；版本演进遵循 [SemVer 2.0.0](https://github.com/kense-labs/kense/blob/main/ecosystem/VERSIONING.md)。

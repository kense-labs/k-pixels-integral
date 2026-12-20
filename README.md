# k-pixels-integral

K1436 · 积分图生成 · **v0.1.0** · K `>=0.8.5` · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

纯 K 二维积分图(Summed-Area Table)生成器，构建前缀和表并以 O(1) 容斥公式查询任意子矩形面积和。

## 架构与安装

根门面 [`pixels_integral.k`](pixels_integral.k) 暴露公开类型与 API，核心实现隔离在 [`internal/`](internal/) 目录。

在消费项目运行以下命令安装并锁定兼容版本，随后在源码中 `import pixels_integral;`：

```sh
k add kense-labs/k-pixels-integral --version "^0.1.0"
k lock
k audit
```

## 本地验证与版本演进

[实现](pixels_integral.k) · [端到端测试](tests/e2e.k) · [形式化验证与反例](verification/README.md) · [变更日志](CHANGELOG.md)

```sh
k task ci
# 或分步执行：
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
k publish --dry-run
```

验证域：矩形端点 x1,y1,x2,y2 合法/逆序/越界组合共 32 组积分图查询验证。

[设计](DESIGN.md)、[接口草案](API.md)与[验收规划](ACCEPTANCE.md)保留立项约定；版本演进遵循 [SemVer 2.0.0](https://github.com/kense-labs/kense/blob/main/ecosystem/VERSIONING.md)。

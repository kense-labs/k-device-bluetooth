# k-device-bluetooth

K1125 · 经典蓝牙通信 · **v0.1.0** · K `>=0.8.5` · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

经典蓝牙 RFCOMM 通道打开器，校验设备已配对、射频在线与通道号 1..30 范围，防止重复占用已开通道。

## 架构与安装

根门面 [`device_bluetooth.k`](device_bluetooth.k) 暴露公开类型与 API，核心实现隔离在 [`internal/`](internal/) 目录。

在消费项目运行以下命令安装并锁定兼容版本，随后在源码中 `import device_bluetooth;`：

```sh
k add kense-labs/k-device-bluetooth --version "^0.1.0"
k lock
k audit
```

## 本地验证与版本演进

[实现](device_bluetooth.k) · [端到端测试](tests/e2e.k) · [形式化验证与反例](verification/README.md) · [变更日志](CHANGELOG.md)

```sh
k task ci
# 或分步执行：
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
k publish --dry-run
```

验证域：配对态、射频开关、通道号 0..31 共 32 组 RFCOMM 通道校验。

[设计](DESIGN.md)、[接口草案](API.md)与[验收规划](ACCEPTANCE.md)保留立项约定；版本演进遵循 [SemVer 2.0.0](https://github.com/kense-labs/kense/blob/main/ecosystem/VERSIONING.md)。

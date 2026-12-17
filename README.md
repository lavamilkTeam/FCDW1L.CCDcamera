# FCDW1L.CCDcamera

基于 Sony ICX493AQ 的掌上 CCD 相机。使用单反式光学腰平取景器，背屏只显示菜单和状态。原型计划由 STM32 负责机身控制，EBAZ4205 上的 Zynq-7010 负责采集和存储。

**当前阶段**　工程初始化。可以在电脑上测试单次拍摄请求和触发逻辑，板级驱动、CCD 时序、PCB 和机械设计尚未完成。

## 工程导航

| 目录 | 内容 |
| --- | --- |
| [docs](docs/README.md) | 系统分工、接口约定和参考资料 |
| [stm32](stm32/README.md) | 机身固件、板级工程和主机单元测试 |
| [verilog](verilog/README.md) | Zynq PL 的 RTL、仿真和引脚约束 |
| [zynq](zynq/README.md) | Zynq PS 的采集缓冲和 RAW 存储软件 |
| [pcb](pcb/README.md) | 原理图、PCB、项目器件库和物料清单 |
| [3d](3d/README.md) | 可编辑 CAD、STEP 交换文件和工程图 |
| [tools](tools/check_boundaries.py) | 跨目录依赖检查 |

## 本地验证

需要 GNU Make、Python 3.9 及以上版本、C11 编译器和 Icarus Verilog（含 vvp）。在仓库根目录执行以下命令，无需连接开发板。

```sh
make check
```

也可分别运行 `make boundaries`、`make test-stm32` 和 `make sim`。生成文件放在 `build/` 下，`make clean` 清理构建结果。

第一次修改跨板信号时，先看 [拍摄请求接口](docs/interfaces/capture.md)。提交时一起更新接口文档、两端实现及其测试。

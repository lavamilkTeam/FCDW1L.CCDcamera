# Zynq PL

在根目录运行 `make sim`，用 Icarus Verilog 验证单次触发、忙时丢弃和复位行为。

- [rtl/](rtl/) 放可综合的 Verilog 模块。
- [sim/](sim/) 放测试平台及仿真激励，仅通过模块端口驱动和观察。
- [constraints/](constraints/) 放与具体板卡版本匹配的 XDC 文件。

当前模块的输入与 `clk` 同步。板间异步信号必须先经过单独验证的输入处理，不能把此模块直接作为外部引脚接口。

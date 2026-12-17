# 电路设计

| 位置 | 内容 |
| --- | --- |
| [boards/](boards/) | 每块板一个目录，同一目录保留原理图、PCB 和工程配置 |
| [libraries/](libraries/) | 项目专用原理图符号、封装和器件模型 |
| [bom/](bom/) | 按板名和版本保存物料清单，使用 [CSV 模板](bom/template.csv) |
| [connectors.csv](connectors.csv) | 从连接器针号追溯到信号、对端引脚、电平和依据 |

两张表目前只有表头。板名、版本和针脚方向核实后再填写。板卡的 STEP 导出件放在 [3d/step/](../3d/step/)，文件名保留板名与版本。

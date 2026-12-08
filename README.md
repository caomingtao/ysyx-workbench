本项目基于“一生一芯” (YSYX) 工作台开发，核心代码位于 `npc` 目录下。

```text
.
├── abstract-machine        
├── fceux-am            
├── nemu                    
├── npc                     # 基于 RISC-V 的单周期 sCPU 设计
│   ├── csrc                # C++ 测试平台 (Verilator 仿真环境)
│   ├── sEMU                # C 语言编写的指令集模拟器
│   ├── vsrc                # Verilog 源代码 (RTL)
│   ├── constr              # NVBoard 引脚绑定约束文件
│   └── Makefile            # 自动化构建脚本 (make sim 运行)
├── nvboard                 
├── AGENTS.md               
├── init.sh                 
├── Makefile                
└── README.md               

```markdown
![cpu设计图](image/image1.png)

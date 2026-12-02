module top (
    input wire clk,   // 注意逗号
    input wire rst   // 最后没有符号
);

   // 【核心】声明两根内部导线，用来连接 pc 和 sum
    wire [7:0] pc_out;   // 从 pc 连到 sum
    wire [7:0] next_pc;  // 从 sum 连回 pc
    wire [7:0] inst_data; // 新增：连接 IMEM 吐出来的指令
    wire [7:0] file_1; //寄存器堆输出   
    wire [7:0] file_2;
    wire [7:0] c_out;//alu的输出
    // 1. PC 模块
    pc t_pc (
        .clk (clk),
        .rst (rst),
        .in  (next_pc),  // 【连线】接 sum 算出来的结果

        .out (pc_out)    // 【连线】把 pc 的输出放出去
    );

    // 2. 加法器模块
    add #(8) t_add (
        .a (8'b00000001), // 固定加 1
        .b (pc_out),      // 【连线】接 pc 的当前值

        .c (next_pc)      // 【连线】算出来的结果，连回 pc 的 in
    );   
  
    // 3. 指令存储器模块（IMEM）
    imem t_imem (
        .addr (pc_out[2:0]), // 【核心连线】截取 PC 最低 3 位给 IMEM

        .inst (inst_data)    // 接收 IMEM 吐出来的指令
    );

    // 4. 寄存器堆
    file t_file (
        .clk (clk),
        .rst (rst),
	.we (1'b1),
	.raddr1 ([3:2] inst_data),
	.raddr2 ([1:0] inst_data),
	.waddr ([5:4] inst_data),
	.wdata ([3:0] inst_data),

	.rdata1(file_1),
	.rdata2(file_2),
    );

    // 5. alu
    alu t_alu (
	.a(file_1),
	.b(file_1),

	.c(c_out),
    );












endmodule

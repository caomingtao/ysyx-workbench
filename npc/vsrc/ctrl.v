module ctrl(
    input  wire [7:0] inst,
    output wire       write_we, // 给 RegFile 的 wen
    output wire       ws,   // 给 wdata 选择 MUX 的 S 端
    output wire       rs,   // 给 raddr1 选择 MUX 的 S 端
    output wire       is_branch // 告诉顶层：我是跳转指令
);
    wire [1:0] opcode = inst[7:6];

    // 1. write_we: 只有 add(00) 和 li(10) 是 1，bner0(11) 是 0
    assign write_we = (opcode == 2'b00) || (opcode == 2'b10);

    // 2. mux_ws: 1 代表选立即数，0 代表选 ALU 结果
    // 只有 li(10) 需要写入立即数
    assign ws = (opcode == 2'b10);

    // 3. mux_rs: 1 代表选 R0 地址(00)，0 代表选 rs1 字段(inst[3:2])
    // 因为 li(10) 不需要读寄存器，bner0(11) 需要读 R0。
    // 只有 add(00) 才需要读正常的 rs1 字段。
    assign rs = (opcode == 2'b10) || (opcode == 2'b11);

    // 4. is_branch: 只有 bner0(11) 是 1
    assign is_branch = (opcode == 2'b11);

endmodule
	


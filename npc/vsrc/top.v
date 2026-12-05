module top (
	input wire clk,   
	input wire rst   
);
//out代表输出，next代表输入,数据通路主干道pc->imem->file->alu，然后各种组件
wire [7:0] pc_out;
wire [7:0] inst_out;
wire [7:0] rdata1_out;
wire [7:0] rdata2_out;
wire [7:0] alu_out;
wire [7:0] add_out;

wire [7:0] pc_next;
wire [1:0] raddr1_next;
wire [7:0] wdata_next;

//控制信号
wire write_we;
wire ws;
wire rs;
wire is_branch;

//1.pc计数器
pc t_pc(
	.clk (clk),
    .rst (rst),
        	
	.in (pc_next),  
    .out (pc_out)
);

//2.指令存储器
imem t_imem(
	.addr (pc_out[2:0]),
	.inst (inst_out)
);

//3.寄存器堆
file t_file(
	.clk (clk),
    .rst (rst),
	.we (write_we),
	//读
	.raddr1 (raddr1_next),
	.rdata1 (rdata1_out),
	.raddr2 (inst_out[1:0]),
	.rdata2 (rdata2_out),
	//写	
	.waddr  (inst_out[5:4]),
	.wdata  (wdata_next)
);

//4.alu
alu t_alu(
	.a(rdata1_out),
	.b(rdata2_out),
	.c(alu_out)
);

//5.mux
mux21 #(2) mux_raddr1 (
	.a(2'b0),
	.b(inst_out[3:2]),
	.s(rs),
	.y(raddr1_next)
);
mux21 #(8) mux_wdata (
	.a({4'b0,inst_out[3:0]}),
	.b(alu_out),
	.s(ws),
	.y(wdata_next)
);
mux21 #(8) mux_branch (
	.a(add_out),
	.b({4'b0,inst_out[5:2]}),
	.s(is_branch),
	.y(pc_next)
);

//6.控制器
ctrl t_ctrl(
	.write_we(write_we),
	.ws(ws),
	.rs(rs),
	.is_branch(is_branch)
);

//7.add
add t_add(
	.a(8'b1),
	.b(pc_out),
	.c(add_out)
);


endmodule

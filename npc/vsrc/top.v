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

//1.pc计数器
pc t_pc(
	.clk (clk),
    .rst (rst),
        	
	.in (),  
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
	.we (),
	//读
	.raddr1 (),
	.rdata1 (rdata1_out),
	.raddr2 (inst_out[1:0]),
	.rdata2 (rdata2_out),
	//写	
	.waddr  (inst_out[5:4]),
	.wdata  ()
);

//4.alu
alu t_alu(
	.a(rdata1_out),
	.b(rdata2_out),
	.c(alu_out)
);

//5.mux
mux21 #(8) mux_wdata (
	.a(),
	.b(),
	.s(),
	.y()
);
mux21 #(8) mux_raddr1 (
	.a(),
	.b(),
	.s(),
	.y()
);
mux21 #(8) mux_branch (
	.a(),
	.b(),
	.s(),
	.y()
);

//6.控制器
ctrl t_ctrl(
	.write_we(),
	.ws(),
	.rs(),
	.is_branch
);

//7.add
add t_add(
	.a(8'b1),
	.b(),
	.c()
);


endmodule

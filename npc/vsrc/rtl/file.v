//register file 
module file(
	input  wire	clk,
	input  wire	rst,
	input  wire     we,
//两个读端口
    	input  wire [1:0] raddr1,
   	output wire [7:0] rdata1,
   	input  wire [1:0] raddr2,
   	output wire [7:0] rdata2,
//一个写端口	
   	input  wire [1:0] waddr,
   	input  wire [7:0] wdata
);
// 1. 声明一根超级总线：4个8位宽的槽位
    wire [7:0] r_out [0:3]; 
    
    // 2. 声明写使能的数组
    wire [3:0] we_dec;

    // 3. 写地址译码（一行搞定）
    // 如果 waddr=0 或 we=0，第0位就是0；以此类推。
    assign we_dec[0] = 1'b0; // R0 永远不写
    assign we_dec[1] = we & (waddr == 2'b01);//比较器
    assign we_dec[2] = we & (waddr == 2'b10);
    assign we_dec[3] = we & (waddr == 2'b11);

    // 4. 实例化 4 个触发器（现在全用数组下标）
    Reg #(8, 8'h00) i_reg0 (clk, rst, wdata, r_out[0], we_dec[0]); 
    Reg #(8, 8'h00) i_reg1 (clk, rst, wdata, r_out[1], we_dec[1]);
    Reg #(8, 8'h00) i_reg2 (clk, rst, wdata, r_out[2], we_dec[2]);
    Reg #(8, 8'h00) i_reg3 (clk, rst, wdata, r_out[3], we_dec[3]);

    // 5. 读操作：直接查数组，R0 硬件保证是0，不用再写一遍 ?
    // 但如果为了防止综合工具把 r_out[0] 优化掉，保留三目运算符也行。
    // 其实因为 r_out[0] 是 Reg 实例化出来的，且复位是 0，wen 是 0，所以直接输出 r_out 就行。
    assign rdata1 = (raddr1 == 2'b00) ? 8'h00 : r_out[raddr1];
    assign rdata2 = (raddr2 == 2'b00) ? 8'h00 : r_out[raddr2];//三目真选a：假选b

endmodule

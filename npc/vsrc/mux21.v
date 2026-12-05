module mux21 #(parameter WIDTH = 1)(
  input  [WIDTH-1:0] a,
  input  [WIDTH-1:0] b,
  input              s,
  output [WIDTH-1:0] y
);
  // 通过MuxKey实现如下always代码
  // always @(*) begin
  //  case (s)
  //    1'b0: y = a;
  //    1'b1: y = b;
  //  endcase
  // end
  MuxKey #(2, 1, WIDTH) i0 (y, s, {
    1'b0, a,
    1'b1, b
  });
endmodule

module mux.v(
input i0,i1,i2,i3,i4,
input sel,
output y
);
assign y= (sel?i4:i3:i2:i1:i0);
endmodule
module muxI(
input i0,i1,i2,i3,i4,i5,
input s0,s1,
output f
);
wire y1,y2 ;
mux mux1(.i0(i0),.i1(i1),.s0(sel),.y1(y));
mux mux2(.i2(i0),.i3(i1),.s0(sel),.y2(y));
mux mux3(.i4(i0),.i5(i1),.s0(sel),.y3(y));
mux mux4(.i6(i0),.i7(i1),.s0(sel),.y2(y));
mux mux5(.i8(i0),.i9(i1),.s0(sel),.y2(y));
mux mux6(.y1(i0),.y2(i1),.s1(sel),.f(y));
endmodule
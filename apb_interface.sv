module apb_interface(input penable,pwrite,input [2:0]psel,
input [31:0]paddr,pwdata,output penable_out,pwrite_out,
output [2:0]psel_out,output [31:0]paddr_out,pwdata_out,output reg [31:0]pr_data);

assign psel_out=psel;
assign paddr_out=paddr;
assign pwdata_out=pwdata;
assign pwrite_out=pwrite;
assign penable_out=penable;

always@(*)
begin
if(!pwrite && penable)
pr_data = {$random}%256;
else
pr_data=32'd0;
end
endmodule


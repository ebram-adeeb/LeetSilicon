// ============================================================
// ID: rtl17 — Binary Pointer + Gray Pointer (CDC/FIFO-style)
// ============================================================
// Goal: maintain binary counter and compute Gray version for safe CDC compare. 

module gray_ptr #(
  parameter int W = 4
) (
  input  logic         clk,
  input  logic         rst_n,
  input  logic         inc,
  output logic [W-1:0] bin_ptr,
  output logic [W-1:0] gray_ptr
);

  always_ff @(posedge clk or negedge rst_n) begin 
    if(~rst_n) 
      bin_ptr <= 'b0;
    else if(inc == 1)
      bin_ptr <= bin_ptr+1;
  end

  assign gray_ptr = bin_ptr ^ (bin_ptr >> 1);

endmodule

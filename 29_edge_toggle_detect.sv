// ============================================================
// ID: rtl1 — Edge / Toggle Detector
// ============================================================
// Goal: detect rising, falling, and any toggle using previous-sample compare. 

module edge_toggle_detect (
  input  logic clk,
  input  logic rst_n,
  input  logic sig_in,
  output logic rise_pulse,
  output logic fall_pulse,
  output logic toggle_pulse
);

  logic [1:0]sig_hist;

  always_ff @( posedge clk or negedge rst_n ) begin
    if(~rst_n) begin
      sig_hist <= 2'b00;
    end
    else begin 
      sig_hist <= (sig_hist << 1) | sig_in;
    end 
  end
  assign rise_pulse   = (sig_hist == 2'b01);
  assign fall_pulse   = (sig_hist == 2'b10); 
  assign toggle_pulse = (^sig_hist); 

endmodule
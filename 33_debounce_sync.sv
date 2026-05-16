// ============================================================
// ID: rtl5 — Debounce + Synchronize + Rising Pulse
// ============================================================
// Goal: 2FF sync async input, require stable-high for >=2 cycles, pulse on rise. 

module debounce_sync (
  input  logic clk,
  input  logic rst_n,
  input  logic async_in,
  output logic debounced_level,
  output logic debounced_rise_pulse
);

  logic s1, s2;
  logic sync_in;
  logic [1:0] hi_hist;
  always_ff @( posedge clk or negedge rst_n ) begin
    if(~rst_n) begin
        s1 <= 0; s2 <= 0; 
    end 
    else begin
        s1 <= async_in; s2 <= s1; 
    end
  end

  assign sync_in = s2;
  
  always_ff @( posedge clk or negedge rst_n ) begin
    if(~rst_n) begin
        hi_hist <= 2'b00;
    end 
    else begin
        hi_hist <= (hi_hist << 1) | sync_in;
        if (hi_hist == 2'b11) begin
            debounced_level <= 1;
        end
        else if (hi_hist == 2'b00)
            debounced_level <= 0;
    end
  end
  logic debounced_d;
  always_ff( posedge clk or negedge rst_n ) begin
    if (~rst_n) 
        debounced_d <= 0;
    else
        debounced_d <= debounced_level;
  end
  assign debounced_rise_pulse = debounced_level & ~debounced_d;
endmodule

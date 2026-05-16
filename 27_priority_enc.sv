
// ============================================================
// Priority Encoder (out + valid) (TEMPLATE)
// ============================================================
// Finds index of highest-priority '1' bit.
// When input==0: valid=0 and out=0 (stable).

module priority_enc #(
  parameter int unsigned N         = 8,
  parameter bit          LSB_FIRST = 1  // 1 => bit0 highest priority, 0 => MSB highest
) (
  input  logic [N-1:0]             in,
  output logic [$clog2(N)-1:0]     out,
  output logic                     valid
);

  always_comb begin
    valid = |in;
    if (~valid) 
      out = 'b0;
    else if (LSB_FIRST) begin
      for(int i = N-1; i>=0; i--) begin
        if (in[i]) 
          out = i;
      end
    end else begin
      for(int i = 0; i<N; i++) begin
        if (in[i]) 
          out = i;
      end
    end
  end

endmodule
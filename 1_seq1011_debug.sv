module seq1011_debug (
  input  logic clk, rst, in_bit,
  output logic detect
);
  typedef enum logic [1:0] {S0, S1, S10, S101} state_t;
  state_t state, next_state;

  always_comb begin
    case (state)
      S0:   next_state = in_bit ? S1   : S0;
      S1:   next_state = in_bit ? S1   : S10;
      S10:  next_state = in_bit ? S101 : S0;  // BUG: should be S101 — pattern never completes
      S101: next_state = in_bit ? S1   : S10;
      default: next_state = S0;
    endcase
  end
  always_ff @( posedge clk or posedge rst) begin
    if (rst) 
      state <= S0;
    else 
      state <= next_state;
  end
  assign detect = (state == S101) && in_bit;
endmodule
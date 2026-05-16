
// ============================================================
// N-to-2^N Binary Decoder (with enable) (TEMPLATE)
// ============================================================
// When en=1: one-hot output where out[in] = 1, all others 0.
// When en=0: out = 0.

module decoder #(
  parameter int unsigned N = 3
) (
  input  logic [N-1:0]       in,
  input  logic               en,
  output logic [(1<<N)-1:0]  out
);

  assign out = en ? ( ( {(1<<N){1'b0}} | 'b1) << in ) : '0;
endmodule


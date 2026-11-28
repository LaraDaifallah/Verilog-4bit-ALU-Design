// checks both alus against every input and opcode
module alu_tb;
  reg [3:0] a, b;
  reg [2:0] op;
  wire [3:0] res_beh, res_df;
  wire ca_beh, cs_beh, ca_df, cs_df;
  reg [3:0] expected;
  integer i, j, k, errors;

  alu_behavioral beh (.a(a), .b(b), .op(op), .Cout(res_beh), .cout_add(ca_beh), .cout_sub(cs_beh));
  alu_dataflow   df  (.a(a), .b(b), .op(op), .result(res_df), .cout_add(ca_df), .cout_sub(cs_df));

  initial begin
    errors = 0;
    for (k = 0; k < 4; k = k + 1)
      for (i = 0; i < 16; i = i + 1)
        for (j = 0; j < 16; j = j + 1) begin
          a = i; b = j; op = k;
          #1;
          case (k)
            0: expected = a - b;
            1: expected = a + b;
            2: expected = a | b;
            3: expected = a & b;
          endcase
          if (res_beh !== expected || res_df !== expected) begin
            errors = errors + 1;
            $display("FAIL op=%b a=%0d b=%0d beh=%b df=%b expected=%b", op, a, b, res_beh, res_df, expected);
          end
        end

    // unused opcodes should give high z
    op = 3'b101; #1;
    if (res_beh !== 4'bzzzz || res_df !== 4'bzzzz) errors = errors + 1;

    if (errors == 0) $display("PASS: all 1024 cases match for both alus");
    else $display("FAILED: %0d mismatches", errors);
    $finish;
  end
endmodule

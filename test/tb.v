`default_nettype none
`timescale 1ns / 1ps

/* This testbench just instantiates the module and makes some convenient wires
   that can be driven / tested by the cocotb test.py.
*/

module tb;
  reg  [7:0] ui_in  = 8'h00;
  reg  [7:0] uio_in = 8'h00;
  reg        clk = 0, rst_n = 0, ena = 1;
  wire [7:0] uo_out, uio_out, uio_oe;
  integer errors = 0;

  tt_um_edu_logic_gates dut (
    .ui_in(ui_in), .uo_out(uo_out),
    .uio_in(uio_in), .uio_out(uio_out), .uio_oe(uio_oe),
    .ena(ena), .clk(clk), .rst_n(rst_n)
  );

  always #5 clk = ~clk;

  task reset;
    begin
      rst_n = 0;
      repeat (4) @(negedge clk);
      rst_n = 1;
    end
  endtask

  integer i;
  reg a, b;

  initial begin
    $dumpfile("tb.vcd");
    $dumpvars(0, tb);

    reset;
    for (i = 0; i < 4; i = i + 1) begin
      a = i[0];
      b = i[1];
      ui_in = {6'b000000, b, a};
      #1;
      if (uo_out !== {a & ~b, ~a, ~(a ^ b), ~(a | b), ~(a & b), a ^ b, a | b, a & b}) begin
        errors = errors + 1;
        $display("FAIL a=%b b=%b uo_out=%b", a, b, uo_out);
      end
    end

    if (errors == 0) $display("PASS");
    else             $display("FAIL: %0d error(s)", errors);
    $finish;
  end

  initial begin
    #5000000;
    $display("TIMEOUT");
    $finish;
  end
endmodule


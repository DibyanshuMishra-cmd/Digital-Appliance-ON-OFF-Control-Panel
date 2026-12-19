`timescale 1ns/1ps
module appliance_panel_tb;
  reg sw1, sw2, sw3;
  wire led1, led2, led3;
  wire led1_en, led2_en, led3_en;
  integer i;
  appliance_panel dut (
    .sw1(sw1), .sw2(sw2), .sw3(sw3),
    .led1(led1), .led2(led2), .led3(led3),
    .led1_en(led1_en), .led2_en(led2_en),
    .led3_en(led3_en));
  initial begin
    $dumpfile("panel.vcd");
    $dumpvars(0, appliance_panel_tb);
    for (i=0; i<8; i=i+1) begin
      {sw1,sw2,sw3} = i[2:0];
      #10;
      if ({led1,led2,led3} !== ~i[2:0] ||
          {led1_en,led2_en,led3_en} !== 3'b111)
        $fatal(1, "FAIL: %b", i[2:0]);
      else $display("PASS: %b -> %b", i[2:0], {led1,led2,led3});
    end
    $display("All 8 vectors passed");
    $finish;
  end
endmodule

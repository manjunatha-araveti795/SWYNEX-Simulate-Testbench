`timescale 1ns/1ps
module tb_digital_controller;
 reg clk, reset, enable, input_a, input_b; wire output_y; integer pass_count, fail_count;
 digital_controller dut(.clk(clk),.reset(reset),.enable(enable),.input_a(input_a),.input_b(input_b),.output_y(output_y));
 initial clk=0; always #5 clk=~clk;
 task check_case; input [8*8-1:0] case_name; input r,en,a,b,expected; begin
  @(negedge clk); reset=r; enable=en; input_a=a; input_b=b; @(posedge clk); #1;
  if(output_y===expected) begin $display("PASS %0s: expected=%b observed=%b",case_name,expected,output_y); pass_count=pass_count+1; end
  else begin $display("FAIL %0s: expected=%b observed=%b",case_name,expected,output_y); fail_count=fail_count+1; end
 end endtask
 initial begin pass_count=0; fail_count=0; reset=0; enable=0; input_a=0; input_b=0;
  $dumpfile("tb_digital_controller.vcd"); $dumpvars(0,tb_digital_controller);
  $display("Starting supplied 16-record practice-data test...");
        check_case("T01", 1'b0, 1'b0, 1'b0, 1'b0, 1'b0);
        check_case("T02", 1'b0, 1'b0, 1'b0, 1'b1, 1'b0);
        check_case("T03", 1'b0, 1'b0, 1'b1, 1'b0, 1'b0);
        check_case("T04", 1'b0, 1'b0, 1'b1, 1'b1, 1'b0);
        check_case("T05", 1'b0, 1'b1, 1'b0, 1'b0, 1'b0);
        check_case("T06", 1'b0, 1'b1, 1'b0, 1'b1, 1'b0);
        check_case("T07", 1'b0, 1'b1, 1'b1, 1'b0, 1'b0);
        check_case("T08", 1'b0, 1'b1, 1'b1, 1'b1, 1'b1);
        check_case("T09", 1'b1, 1'b0, 1'b0, 1'b0, 1'b0);
        check_case("T10", 1'b1, 1'b0, 1'b0, 1'b1, 1'b0);
        check_case("T11", 1'b1, 1'b0, 1'b1, 1'b0, 1'b0);
        check_case("T12", 1'b1, 1'b0, 1'b1, 1'b1, 1'b0);
        check_case("T13", 1'b1, 1'b1, 1'b0, 1'b0, 1'b0);
        check_case("T14", 1'b1, 1'b1, 1'b0, 1'b1, 1'b0);
        check_case("T15", 1'b1, 1'b1, 1'b1, 1'b0, 1'b0);
        check_case("T16", 1'b1, 1'b1, 1'b1, 1'b1, 1'b0);
  $display("SUMMARY: PASS=%0d FAIL=%0d",pass_count,fail_count); $finish; end
endmodule

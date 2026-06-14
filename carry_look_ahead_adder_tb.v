`include "carry_look_ahead_adder.v"

module tb;

reg  [3:0] A;
reg  [3:0] B;
reg        Cin;

wire [3:0] Sum;
wire       Cout;

// Instantiate the DUT
cla_4bit dut (
    .A(A),
    .B(B),
    .Cin(Cin),
    .Sum(Sum),
    .Cout(Cout)
);

initial begin
    $display("Simulation Start");

    $monitor("time=%0t A=%b B=%b Cin=%b | Sum=%b Cout=%b",
              $time, A, B, Cin, Sum, Cout);

    repeat (10) begin
        {A, B, Cin} = $random;
	#10;
    end
end

endmodule

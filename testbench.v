module testbench;

reg reset, enable, input_a, input_b;
reg expected_output;
wire output_y;

integer i;
integer pass_count;
integer fail_count;

reg [4:0] test_vectors [0:15];

digital_controller uut (
    .reset(reset),
    .enable(enable),
    .input_a(input_a),
    .input_b(input_b),
    .output_y(output_y)
);

initial begin

    pass_count = 0;
    fail_count = 0;

    test_vectors[0]  = 5'b00000;
    test_vectors[1]  = 5'b00010;
    test_vectors[2]  = 5'b00100;
    test_vectors[3]  = 5'b00110;
    test_vectors[4]  = 5'b01000;
    test_vectors[5]  = 5'b01010;
    test_vectors[6]  = 5'b01100;
    test_vectors[7]  = 5'b01111;
    test_vectors[8]  = 5'b10000;
    test_vectors[9]  = 5'b10010;
    test_vectors[10] = 5'b10100;
    test_vectors[11] = 5'b10110;
    test_vectors[12] = 5'b11000;
    test_vectors[13] = 5'b11010;
    test_vectors[14] = 5'b11100;
    test_vectors[15] = 5'b11110;

    $display("Reset Enable A B | Expected Actual");

    for (i = 0; i < 16; i = i + 1) begin

        {reset, enable, input_a, input_b, expected_output}
        = test_vectors[i];

        #10;

        $display("%b %b %b %b | %b %b",
        reset, enable, input_a, input_b,
        expected_output, output_y);

        if (output_y === expected_output) begin
            $display("PASS");
            pass_count = pass_count + 1;
        end
        else begin
            $display("FAIL");
            fail_count = fail_count + 1;
        end
    end

    $display("Total PASS = %0d", pass_count);
    $display("Total FAIL = %0d", fail_count);

    $finish;
end

endmodule

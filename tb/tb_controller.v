`timescale 1ns/1ns
module tb_controller;
    reg reset, enable, input_a, input_b, expected;
    wire out;
    integer fd, n, r, pass, fail;
    reg [8*128-1:0] line;
    reg [8*8-1:0] id;

    controller dut (.reset(reset), .enable(enable), .input_a(input_a),
                    .input_b(input_b), .out(out));

    task check(input [8*40-1:0] name, input exp);
        begin
            #10;
            if (out === exp) pass = pass + 1; else fail = fail + 1;
            $display("%0s | r=%b en=%b a=%b b=%b | expected=%b observed=%b | %0s",
                     name, reset, enable, input_a, input_b, exp, out,
                     (out === exp) ? "PASS" : "FAIL");
        end
    endtask

    initial begin
        $dumpfile("results/controller.vcd");
        $dumpvars(0, tb_controller);
        pass = 0; fail = 0;
        fd = $fopen("data/practice-data.csv", "r");
        if (fd == 0) begin $display("ERROR: cannot open CSV"); $finish; end
        r = $fgets(line, fd);                       // skip header
        while ($fgets(line, fd) > 0) begin
            n = $sscanf(line, "%3s,%b,%b,%b,%b,%b", id, reset, enable,
                        input_a, input_b, expected);
            if (n == 6) check(id, expected);
            else begin fail = fail + 1; $display("BAD ROW: %0s", line); end
        end
        $fclose(fd);

        // Extra synthetic cases
        {reset, enable, input_a, input_b} = 4'b011x; check("X1 missing input_b", 1'bx);
        {reset, enable, input_a, input_b} = 4'b111x; check("X2 missing input_b in reset", 1'b0);
        {reset, enable, input_a, input_b} = 4'b01z1; check("X3 floating input_a (violation)", 1'bx);

        $display("TOTAL: %0d passed, %0d failed", pass, fail);
        $finish;
    end
endmodule

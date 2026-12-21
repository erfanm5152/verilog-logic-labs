module tb_logic;
    logic [2:0] bits;
    logic       parity_bit, parity_sop;
    logic [1:0] select, encoded;
    logic [3:0] data, decoded;
    logic       encoded_valid, mux_value;
    logic [3:0] address;
    logic [15:0] decoded16;
    logic [2:0] a3, b3;
    logic [7:0] a8, b8;
    logic lt3, eq3, gt3;
    logic lt8, eq8, gt8;

    parity3 parity_dut(bits, parity_bit, parity_sop);
    decoder decode4_dut(select, decoded);
    decoder #(.INDEX_BITS(4)) decode16_dut(address, decoded16);
    encoder4 encode_dut(data, encoded, encoded_valid);
    mux4 mux_dut(data, select, mux_value);
    compare_unsigned #(.WIDTH(3)) cmp3_dut(a3, b3, lt3, eq3, gt3);
    compare_unsigned cmp8_dut(a8, b8, lt8, eq8, gt8);

    initial begin
        for (int pattern = 0; pattern < 8; pattern++) begin
            bits = pattern;
            #1;
            if (parity_bit !== ^bits || parity_sop !== parity_bit)
                $fatal(1, "Parity mismatch for %b", bits);
        end
        for (int i = 0; i < 16; i++) begin
            address = i;
            data = i;
            for (int j = 0; j < 4; j++) begin
                select = j;
                #1;
                if (decoded !== (4'b0001 << j) || decoded16 !== (16'b1 << i))
                    $fatal(1, "Decoder mismatch for %0d/%0d", j, i);
                if (mux_value !== data[j])
                    $fatal(1, "Multiplexer mismatch for data=%b select=%d", data, select);
                if (i == (1 << j) && (!encoded_valid || encoded !== select))
                    $fatal(1, "One-hot encoding mismatch for %b", data);
            end
            if (!(i == 1 || i == 2 || i == 4 || i == 8) && encoded_valid)
                $fatal(1, "Invalid one-hot input accepted: %b", data);
        end
        for (int a = 0; a < 256; a++) begin
            for (int b = 0; b < 256; b++) begin
                a8 = a;
                b8 = b;
                a3 = a[2:0];
                b3 = b[2:0];
                #1;
                if ({lt8, eq8, gt8} !== {(a < b), (a == b), (a > b)})
                    $fatal(1, "8-bit comparator mismatch for %d/%d", a, b);
                if ({lt3, eq3, gt3} !== {(a3 < b3), (a3 == b3), (a3 > b3)})
                    $fatal(1, "3-bit comparator mismatch for %d/%d", a3, b3);
            end
        end
        $display("PASS: parity, encoding, multiplexing and comparison");
        $finish;
    end
endmodule

module parity3 (
    input  logic [2:0] data,
    output logic       even_parity_bit,
    output logic       even_parity_sop
);
    assign even_parity_bit = ^data;
    assign even_parity_sop = (~data[2] & ~data[1] &  data[0])
                           | (~data[2] &  data[1] & ~data[0])
                           | ( data[2] & ~data[1] & ~data[0])
                           | ( data[2] &  data[1] &  data[0]);
endmodule

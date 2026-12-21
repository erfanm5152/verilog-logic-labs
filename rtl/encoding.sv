module decoder #(
    parameter integer INDEX_BITS = 2
) (
    input  logic [INDEX_BITS - 1:0]       index,
    output logic [(1 << INDEX_BITS) - 1:0] selected
);
    always_comb begin
        selected = '0;
        selected[index] = 1'b1;
    end
endmodule

module encoder4 (
    input  logic [3:0] one_hot,
    output logic [1:0] index,
    output logic       valid
);
    always_comb begin
        valid = 1'b1;
        case (one_hot)
            4'b0001: index = 2'd0;
            4'b0010: index = 2'd1;
            4'b0100: index = 2'd2;
            4'b1000: index = 2'd3;
            default: begin
                index = 2'd0;
                valid = 1'b0;
            end
        endcase
    end
endmodule

module mux4 (
    input  logic [3:0] data,
    input  logic [1:0] select,
    output logic       value
);
    assign value = data[select];
endmodule

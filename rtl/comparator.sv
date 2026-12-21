module compare_unsigned #(
    parameter integer WIDTH = 8
) (
    input  logic [WIDTH - 1:0] left,
    input  logic [WIDTH - 1:0] right,
    output logic               less,
    output logic               equal,
    output logic               greater
);
    assign less = left < right;
    assign equal = left == right;
    assign greater = left > right;
endmodule

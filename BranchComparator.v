// Branch Comparator
module BranchComparator(
    input [31:0] A,
    input [31:0] B,
    input unsigned_compare,
    output equal,
    output less_than
);
    assign equal = (A == B);

    assign less_than = unsigned_compare ?
                       (A < B) :
                       ($signed(A) < $signed(B));
endmodule

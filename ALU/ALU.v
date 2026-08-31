`timescale 1ns / 1ps

module ALU(input [31:0]A, input [31:0]B, input [3:0]fselect, output reg [31:0]out);
    wire [31:0] as_out;
    wire [31:0] id_out;
    wire [31:0] ham_out;

    reg [31:0] B_as;
    reg        cin_as;
    reg [31:0] B_id;
    reg        cin_id;

    adder_32 add_sub(A, B_as, cin_as, as_out);
    adder_32 inc_dec(B, B_id, cin_id, id_out);
    ham_32 ham(B, ham_out);

    always @(*) begin
    B_as = B;
    cin_as = (fselect == 4'd1);

    B_id =32'd1;
    cin_id = (fselect == 4'd13);
        case(fselect)
            // 0: add
            4'd0: begin
                out = as_out;
            end
            // 1: sub (cin is 1)
            4'd1: begin
                out = as_out;
            end

            // 2: and
            4'd2: out = A & B;

            // 3: or
            4'd3: out = A | B;

            // 4: xor
            4'd4: out = A ^ B;

            // 5: nor
            4'd5: out = ~(A | B);

            // 6: sll (shift left logical)
            4'd6: out = A << B[4:0];

            // 7: srl (shift right logical)
            4'd7: out = A >> B[4:0];

            // 8: sra (shift right arithmetic)
            4'd8: out = $signed(A) >>> B[4:0];

            // 9: slt (set less than)
            4'd9: out = ($signed(A) < $signed(B)) ? 32'd1 : 32'd0;

            // 10: sgt (set greater than)
            4'd10: out = ($signed(A) > $signed(B)) ? 32'd1 : 32'd0;

            // 11: not
            4'd11: out = ~B;

            // 12: inc (increment B)
            4'd12: begin
                out = id_out;
            end

            // 13: dec (decrement B; cin=1)
            4'd13: begin
                out = id_out;
            end

            // 14: hamming weight
            4'd14: out = ham_out;

            // 15: lui (load upper immediate)
            4'd15: out = B << 16;

            default: out = 32'd0;
        endcase

    end
    
    
endmodule

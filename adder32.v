module adder32 ( 
	input [31:0] A, 
	input [31:0] B, 
	input Cin, // Biasanya 0 untuk add, 1 untuk sub (dengan B di-invert) 
	output [31:0] Sum, 
	output Cout, // Carry out dari MSB (bit 31) 
	output Overflow // Flag Overflow (Signed Arithmetic) 
); 

	wire [32:0] carry; // Kabel internal untuk carry chain 

	assign carry[0] = Cin; 

	// Generate 32 Full Adders 
	genvar i; 
	generate 
		for (i = 0; i < 32; i = i + 1) begin : adder_loop 
			full_adder FA ( 
				.a(A[i]), 
				.b(B[i]), 
				.cin(carry[i]), 
				.sum(Sum[i]), 
				.cout(carry[i+1]) 
			); 
		end 
	endgenerate 

	assign Cout = carry[32]; 
	// Deteksi Overflow untuk Signed Number: 
	// Terjadi jika Carry-in ke MSB != Carry-out dari MSB 
	// Atau: Overflow = carry[31] XOR carry[32] 
	assign Overflow = carry[31] ^ carry[32]; 

endmodule

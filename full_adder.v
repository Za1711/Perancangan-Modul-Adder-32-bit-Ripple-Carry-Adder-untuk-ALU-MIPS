module full_adder ( 
	input a, 
	input b, 
	input cin, 
	output sum, 
	output cout 
); 
	wire s1, c1, c2; 

	// Instansiasi Half Adder pertama 
	half_adder HA1 ( 
		.a(a), 
		.b(b), 
		.sum(s1), 
		.cout(c1) 
	); 

	// Instansiasi Half Adder kedua 
	half_adder HA2 ( 
		.a(s1), 
		.b(cin), 
		.sum(sum), 
		.cout(c2) 
	); 

	// Logic untuk Carry Out final 
	assign cout = c1 | c2; 
endmodule

`timescale 1ns / 1ps 

module tb_adder32; 

	// Inputs (Reg karena kita memberi nilai di blok initial) 
	reg [31:0] A; 
	reg [31:0] B; 
	reg Cin; 

	// Outputs (Wire karena disambungkan ke output modul) 
	wire [31:0] Sum; 
	wire Cout; 
	wire Overflow; 

	// Instansiasi Unit Under Test (UUT) 
	adder32 uut ( 
		.A(A), 
		.B(B), 
		.Cin(Cin), 
		.Sum(Sum), 
		.Cout(Cout), 
		.Overflow(Overflow) 
	); 

	initial begin 
		// Setup monitoring untuk melihat hasil di console 
		$monitor("Time=%0t | A=%d B=%d Cin=%b | Sum=%d Cout=%b Ovf=%b", $time, A, B, Cin, Sum, Cout, Overflow); 

		// Test Case 1: Penjumlahan Sederhana 
		A = 10; B = 15; Cin = 0; 
		#10;

		// Test Case 2: Penjumlahan dengan Carry 
		A = 32'hFFFFFFFF; B = 1; Cin = 0; // Seharusnya result 0, Cout 1 
		#10; 

		// Test Case 3: Overflow Positif (Signed) 
		// Max Positive (32-bit signed) adalah 2,147,483,647 
		A = 2147483647; B = 1; Cin = 0; 
		// Hasil akan menjadi negatif (secara interpretasi signed), memicu overflow 
		#10; 

		// Test Case 4: Overflow Negatif 
		// Min Negative adalah -2,147,483,648 
		A = -2147483648; B = -1; Cin = 0; 
		#10; 

		A = 10; B = 15; Cin = 1; 
		#10;

		A = -100; B = -150; Cin = 0; 
		#10;

		$finish; 
	end 
endmodule
module subtraction_code(input [3:0]a, b, input cin, output cout ,output [3:0] res ) ;
wire [2:0]C;// wirees to vonnect full adders 
full_adder fa0 (a[0],~b[0],cin, C[0],res[0]);
full_adder fa1 (a[1],~b[1],C[0],C[1],res[1]);
full_adder fa2 (a[2],~b[2],C[1],C[2],res[2]);
full_adder fa3 (a[3],~b[3],C[2],cout,res[3]);
//we wrote ~b because we have subtraction operation (and we need b complement) 
endmodule 
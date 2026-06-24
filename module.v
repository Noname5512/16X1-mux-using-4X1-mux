module mux4to1 (in ,sel , out );
    input [3:0] in ;
    input [1:0] sel ;
    output out; 
    assign out = in[sel];
endmodule

module mux16to1 (inputs , select , outputs) ;
    input [15:0] inputs;
    input [3:0] select ;
    output outputs;
    wire [3:0] w;

    mux4to1 m1(.in(inputs[3:0]),.sel(select[1:0]),.out(w[0]));
    mux4to1 m2(.in(inputs[7:4]),.sel(select[1:0]),.out(w[1]));
    mux4to1 m3(.in(inputs[11:8]),.sel(select[1:0]),.out(w[2]));
    mux4to1 m4(.in(inputs[15:12]),.sel(select[1:0]),.out(w[3]));
    mux4to1 m5(.in(w),.sel(select[3:2]),.out(outputs));
endmodule
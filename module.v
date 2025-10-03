module Encrypt(
    input [63:0]  plaintext  ,
    input [63:0]  secretKey  ,
    output [63:0] ciphertext 
);
    wire [63:0] pre, s1,s2,s3,s4,s5,s6,s7,s8,s9,s10;
    wire [63:0] k1,k2,k3,k4,k5,k6,k7,k8,k9,k10;

    AddRoundKey pre_1(plaintext, secretKey, pre);

    NextKey nk1(secretKey, k1);
    NextKey nk2(k1, k2);
    NextKey nk3(k2, k3);
    NextKey nk4(k3, k4);
    NextKey nk5(k4, k5);
    NextKey nk6(k5, k6);
    NextKey nk7(k6, k7);
    NextKey nk8(k7, k8);
    NextKey nk9(k8, k9);
    NextKey nk10(k9, k10);

    Round r1(pre , k1 , s1 );
    Round r2(s1  , k2 , s2 );
    Round r3(s2  , k3 , s3 );
    Round r4(s3  , k4 , s4 );
    Round r5(s4  , k5 , s5 );
    Round r6(s5  , k6 , s6 );
    Round r7(s6  , k7 , s7 );
    Round r8(s7  , k8 , s8 );
    Round r9(s8  , k9 , s9 );
    Round r10(s9 , k10, ciphertext);
endmodule

module Round(
    input  [63:0] currentState ,
    input  [63:0] roundKey     ,
    output [63:0] nextState    
);
    wire [63:0] afterSub, afterShift;

    SBox s0 (currentState[63:60], afterSub[63:60]);
    SBox s1 (currentState[59:56], afterSub[59:56]);
    SBox s2 (currentState[55:52], afterSub[55:52]);
    SBox s3 (currentState[51:48], afterSub[51:48]);
    SBox s4 (currentState[47:44], afterSub[47:44]);
    SBox s5 (currentState[43:40], afterSub[43:40]);
    SBox s6 (currentState[39:36], afterSub[39:36]);
    SBox s7 (currentState[35:32], afterSub[35:32]);
    SBox s8 (currentState[31:28], afterSub[31:28]);
    SBox s9 (currentState[27:24], afterSub[27:24]);
    SBox s10(currentState[23:20], afterSub[23:20]);
    SBox s11(currentState[19:16], afterSub[19:16]);
    SBox s12(currentState[15:12], afterSub[15:12]);
    SBox s13(currentState[11:8],  afterSub[11:8]);
    SBox s14(currentState[7:4],   afterSub[7:4]);
    SBox s15(currentState[3:0],   afterSub[3:0]);

    ShiftRows u_1(afterSub, afterShift);
    AddRoundKey u_2(afterShift, roundKey, nextState);
endmodule

module SBox(
    input [3:0]in ,
    output [3:0]out
);
    assign out[3]=(in[3]& ~in[2] & ~in[1] & ~in[0]) | (~in[3]& ~in[2] & ~in[1] & in[0]) | (in[3]& in[2] & in[0]) |(in[3]& in[1] & in[0]) |(in[2]& in[1] & in[0]) |(~in[3]& in[2] & ~in[0]);
    assign out[2]=(in[3]& in[2] & ~in[1])|(~in[3] & ~in[1] & ~in[0])|(~in[3] & in[2] & ~in[0])|(in[3] & ~in[2] & in[1])|(~in[2] & in[1] & in[0]);
    assign out[1]=(~in[1]&in[0])|(~in[3]& ~in[2] & ~in[1])|(in[3]& ~in[2]& ~in[0])|(~in[3]& in[2] & in[1] & ~in[0]);
    assign out[0]=(in[2] & ~in[0])|(in[3]& in[2] & in[1] )|(~in[3]& ~in[1] & in[0] )|(in[2]& in[1] & ~in[0] )|(in[3]& in[1] & ~in[0] );
endmodule

module NextKey(
    input  [63:0] currentKey,
    output [63:0] NextKey
);
    assign NextKey = {currentKey[59:0],currentKey[63:60]};
endmodule

module ShiftRows(
    input  [63:0] currentState ,
    output [63:0] nextState    
);
    
    assign nextState[15:0]=currentState[15:0];
    assign nextState[27:16]=currentState[31:20];
    assign nextState[31:28]=currentState[19:16];
    assign nextState[39:32]=currentState[47:40];
    assign nextState[47:40]=currentState[39:32];
    assign nextState[51:48]=currentState[63:60];
    assign nextState[63:52]=currentState[59:48];
endmodule

module AddRoundKey(
    input  [63:0] currentState ,
    input  [63:0] roundKey     ,
    output [63:0] nextState    
);
    assign nextState = (currentState ^ roundKey);
endmodule

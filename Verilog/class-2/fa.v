module fa (
    input n1,
    input n2,
    input n3,
    input Cin,
    output Sum,
    output Cout
);
ha h1(.a(n1),.b(n2),.cin(Cin),.sum(s1),.cout(c1));
ha h2(.a(s1),.b(n3),.cin(c1),.sum(Sum),.cout(Cout));


    
endmodule

module ha (a,b,cin,sum,cout);
    input a;
    input b;input cin;output sum;output cout;
    assign sum=a^b^cin;
    assign cout= a&b | b&cin | a&cin;
endmodule
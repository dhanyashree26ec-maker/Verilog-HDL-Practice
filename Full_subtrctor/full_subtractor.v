module full_subtractor{
  input A, B, Bin,
  output Difference, Bout
};

  assign Difference = A ^ B ^ Bin;
  assign Bout = (~A & B) | (~A & Bin) | (B & Bin);

  endmodule

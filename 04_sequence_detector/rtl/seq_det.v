module seq_detector(input clk, rst, in, output reg detected);
  reg [1:0] state, next_state;
  parameter S0=0, S1=1, S2=2, S3=3;

  always @(posedge clk or posedge rst) begin
    if(rst) state <= S0;
    else state <= next_state;
  end

  always @(*) begin
    case(state)
      S0: next_state = in ? S1 : S0;
      S1: next_state = in ? S1 : S2;
      S2: next_state = in ? S3 : S0;
      S3: next_state = in ? S1 : S2;
      default: next_state = S0;
    endcase
  end

  always @(posedge clk or posedge rst) begin
    if(rst) detected <= 0;
    else detected <= (state==S2 && in);
  end
endmodule
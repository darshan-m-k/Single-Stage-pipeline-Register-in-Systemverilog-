module pipeline_reg #(
  parameter int WIDTH = 8
)(
  input  logic              clk,
  input  logic              rst_n,

  // Input
  input  logic              in_valid,
  output logic              in_ready,
  input  logic [WIDTH-1:0]  in_data,

  // Output
  output logic              out_valid,
  input  logic              out_ready,
  output logic [WIDTH-1:0]  out_data
);

  logic [WIDTH-1:0] data;
  logic             full;

  // Ready when buffer is empty or output is accepting data
  assign in_ready  = !full || out_ready;
  assign out_valid = full;
  assign out_data  = data;

  always_ff @(posedge clk or negedge rst_n) begin
    if (!rst_n) begin
      full <= 1'b0;
      data <= '0;
    end
    else begin
      // Load data
      if (in_valid && in_ready) begin
        data <= in_data;
        full <= 1'b1;
      end
      // Consume data
      else if (out_valid && out_ready) begin
        full <= 1'b0;
      end
    end
  end

endmodule

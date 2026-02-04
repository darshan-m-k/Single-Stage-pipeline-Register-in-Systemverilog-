module tb_pipeline_reg;
   parameter int WIDTH = 8;

  logic clk;
  logic rst_n;

  logic in_valid;
  logic in_ready;
  logic [WIDTH-1:0]  in_data;

  logic out_valid;
  logic out_ready;
  logic [WIDTH-1:0]  out_data;
  
 

  // Instantiate DUT
  pipeline_reg dut (
    .clk(clk),
    .rst_n(rst_n),
    .in_valid(in_valid),
    .in_ready(in_ready),
    .in_data(in_data),
    .out_valid(out_valid),
    .out_ready(out_ready),
    .out_data(out_data)
  );

  // Clock generation
  always #5 clk = ~clk;

  initial begin
    // Initial values
    clk       = 0;
    rst_n     = 0;
    in_valid  = 0;
    in_data   = 8'h00;
    out_ready = 0;

    // Reset
    #10 rst_n = 1;

    // Apply input
    #10;
    in_valid  = 1;
    in_data   = 8'hAA;
    out_ready = 1;

    #10;
    in_valid = 0;

    #30;
    $finish;
  end

  // DISPLAY OUTPUT
  always @(posedge clk) begin
    $display("T=%0t | in_valid=%b in_ready=%b in_data=%h | out_valid=%b out_ready=%b out_data=%h",
             $time, in_valid, in_ready, in_data, out_valid, out_ready, out_data);
  end

endmodule

`timescale 1 ns/1 ns

`define CLOCK_PERIOD 40
`define NUM_VECTORS  50

`define W 4
`define N 20   // Traceback depth
`define T 10
`define n 3    // Output bits
`define k 2    // Input bits
`define m 2    // Constraint length

module tb_b322;

   reg              clock;
   reg              reset;
   
   reg [`k-1:0]     Ux;
   reg              tb_en; // Active Low Enable for Encoder

   wire [`n-1:0]    Rx_enc; 
   wire [`n-1:0]    Rx_dec;

   reg              seq_ready;
   wire [`k-1:0]    Dx;
   wire             sync_error;
   wire             oe;

   integer          i;
   reg [`k-1:0]     sent_history [0:2047]; 
   integer          tx_count;
   integer          rx_count;
   integer          errors;
   reg [`k-1:0]     rand_val;

   ENCODER_322 DUT_ENC (
      .Vx(Rx_enc), 
      .Ux(Ux), 
      .tb_en(tb_en), 
      .clock(clock), 
      .reset(reset)
   );

   assign Rx_dec = Rx_enc;

   bVITERBI_322 TB_U2 (
      .Dx(Dx), 
      .oe(oe), 
      .sync_error(sync_error), 
      .Rx(Rx_dec), 
      .seq_ready(seq_ready), 
      .clock(clock), 
      .reset(reset)
   );

   always begin
      #(`CLOCK_PERIOD/2);
      clock = ~clock;
   end

   always @(posedge clock) begin
      if (reset) begin
         rx_count = 0;
         errors = 0;
      end else if (oe) begin
         if (Dx !== sent_history[rx_count]) begin
            $display("Time %0t | ERROR | RxIdx: %0d | Sent: %b | Recv: %b", 
                     $time, rx_count, sent_history[rx_count], Dx);
            errors = errors + 1;
         end else begin
             $display("Time %0t | OK    | RxIdx: %0d | Sent: %b | Recv: %b", 
                     $time, rx_count, sent_history[rx_count], Dx);
         end
         rx_count = rx_count + 1;
      end
   end

   task send_enc_symbol;
      input [`k-1:0] data;
      input integer  cycles;
      begin
         Ux = data;
         tb_en = 0; 
         @(posedge clock);
         
         tb_en = 1;
         if (cycles > 1) 
            repeat(cycles - 1) @(posedge clock);
      end
   endtask

   initial begin
      clock     = 0;
      reset     = 1;
      seq_ready = 1;
      Ux        = 0;
      tb_en     = 1; 
      tx_count  = 0;
      
      for (i=0; i<2048; i=i+1) sent_history[i] = 0;

      #(`CLOCK_PERIOD * 2); 
      reset = 0; 

      $display("------------------------------------------------");
      $display(" Starting Simulation (Timing: *3 then *14)");
      $display("------------------------------------------------");

      for (i=0; i<10; i=i+1) begin
         rand_val = $random;
         sent_history[tx_count] = rand_val;
         
         send_enc_symbol(rand_val, 3);
         
         tx_count = tx_count + 1;
      end

      for (i=10; i<`NUM_VECTORS; i=i+1) begin
         rand_val = $random;
         sent_history[tx_count] = rand_val;
         
         send_enc_symbol(rand_val, 14);
         
         tx_count = tx_count + 1;
      end
      
      $display("-- Flushing Pipeline --");
      for (i=0; i<(`N + 10); i=i+1) begin
         sent_history[tx_count] = 2'b00; 
         
         send_enc_symbol(2'b00, 14);
         
         tx_count = tx_count + 1;
      end

      seq_ready = 0;
      
      #(`CLOCK_PERIOD*20);

      $display("------------------------------------------------");
      $display(" Simulation Complete");
      $display(" Vectors Sent: %0d", tx_count);
      $display(" Vectors Recv: %0d", rx_count);
      $display(" Total Errors: %0d", errors);
      $display("------------------------------------------------");
      
      $finish;
   end
   
   initial begin
      $dumpfile("decoder_tb.vcd");
      $dumpvars(0, tb_b322);
   end

endmodule
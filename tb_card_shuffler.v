`timescale 1ns / 1ps
module tb_card_shuffler;
    reg          clk;
    reg          rst;
    reg          start;
    wire         done;
    wire [207:0] deck_flat;
    reg  [3:0]   current_card;
    integer      idx;
    card_shuffler uut (
        .clk       (clk),
        .rst       (rst),
        .start     (start),
        .done      (done),
        .deck_flat (deck_flat)
    );
    always #5 clk = ~clk;

    initial begin
        clk   = 0;
        rst   = 1;
        start = 0;
        #20;
        rst = 0;
        #30;
        @(posedge clk);
        start = 1;
        @(posedge clk);
        start = 0;
        wait (done == 1'b1);
        @(posedge clk);
        
        $display("=================================");
        $display("       SHUFFLED 52-CARD DECK     ");
        $display("=================================");
        
        for (idx = 0; idx < 52; idx = idx + 1) begin
            current_card = deck_flat[idx*4 +: 4];
            $display("Position %2d : Card Value %2d", idx, current_card);
        end
        
        $display("=================================");
        #20;

        rst   = 1;
        start = 0;
        #20;
        rst = 0;
        #30;
        @(posedge clk);
        start = 1;
        @(posedge clk);
        start = 0;
        wait (done == 1'b1);
        @(posedge clk);
        
        $display("=================================");
        $display("       SHUFFLED 52-CARD DECK     ");
        $display("=================================");
        
        for (idx = 0; idx < 52; idx = idx + 1) begin
            current_card = deck_flat[idx*4 +: 4];
            $display("Position %2d : Card Value %2d", idx, current_card);
        end
        
        $display("=================================");
        #20;
        $finish;
    end
endmodule

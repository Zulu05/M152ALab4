module card_shuffler (
    input  wire         clk,
    input  wire         rst,
    input  wire         start,       
    output reg          done,       
    output reg  [207:0] deck_flat      
);

    reg [3:0] deck [0:51];
    
    localparam IDLE    = 2'd0,
               SHUFFLE = 2'd1,
               DONE    = 2'd2;
               
    reg [1:0]  state;
    reg [5:0]  i;           
    reg [15:0] lfsr;        
    
    wire [22:0] mult = lfsr * (i + 7'd1);
    wire [5:0]  j = mult[21:16]; 

    integer k;

    initial lfsr = 16'hACE1;
    always @(posedge clk) begin
        lfsr <= {lfsr[14:0], lfsr[15] ^ lfsr[13] ^ lfsr[12] ^ lfsr[10]};
    end

    always @(posedge clk or posedge rst) begin
        if (rst) begin
            state <= IDLE;
            done  <= 1'b0;
            i     <= 6'd51;
            for (k = 0; k < 52; k = k + 1) begin
                deck[k] <= (k % 13) + 4'd1;
            end
        end else begin
            case (state)
                IDLE: begin
                    done <= 1'b0;
                    if (start) begin
                        for (k = 0; k < 52; k = k + 1) begin
                            deck[k] <= (k % 13) + 4'd1;
                        end
                        i     <= 6'd51;
                        state <= SHUFFLE;
                    end
                end

                SHUFFLE: begin
                    deck[i] <= deck[j];
                    deck[j] <= deck[i];

                    if (i == 6'd1) begin
                        state <= DONE;
                    end else begin
                        i <= i - 6'd1;
                    end
                end

                DONE: begin
                    done <= 1'b1;
                    if (start) begin
                        for (k = 0; k < 52; k = k + 1) begin
                            deck[k] <= (k % 13) + 4'd1;
                        end
                        i     <= 6'd51;
                        done  <= 1'b0;
                        state <= SHUFFLE;
                    end
                end
                            
                default: state <= IDLE;
            endcase
        end
    end

    always @(*) begin
        for (k = 0; k < 52; k = k + 1) begin
            deck_flat[k*4 +: 4] = deck[k];
        end
    end

endmodule



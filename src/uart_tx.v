module uart_tx(
    input clk,
    input reset,
    input start,
    input [7:0] data_in,

    output reg tx,
    output reg busy
);

parameter IDLE  = 2'b00;
parameter START = 2'b01;
parameter DATA  = 2'b10;
parameter STOP  = 2'b11;

reg [1:0] state;
reg [2:0] bit_count;
reg [7:0] shift_reg;

always @(posedge clk or posedge reset)
begin

    if(reset)
    begin
        state <= IDLE;
        tx <= 1;
        busy <= 0;
        bit_count <= 0;
        shift_reg <= 0;
    end

    else
    begin

        case(state)

        IDLE:
        begin
            tx <= 1;
            busy <= 0;

            if(start)
            begin
                shift_reg <= data_in;
                state <= START;
                busy <= 1;
            end
        end

        START:
        begin
            tx <= 0;
            state <= DATA;
        end

        DATA:
        begin
            tx <= shift_reg[0];
            shift_reg <= shift_reg >> 1;

            if(bit_count == 7)
            begin
                bit_count <= 0;
                state <= STOP;
            end
            else
            begin
                bit_count <= bit_count + 1;
            end
        end

        STOP:
        begin
            tx <= 1;
            busy <= 0;
            state <= IDLE;
        end

        endcase

    end

end

endmodule
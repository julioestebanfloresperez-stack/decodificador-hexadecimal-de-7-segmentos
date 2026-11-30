// Decodificador hexadecimal de 7 segmentos
// 4 entradas y 7 salidas
// Display de catodo comun
// Salidas activas en alto

module tt_um_hex7seg (
    input  wire [7:0] ui_in,
    output wire [7:0] uo_out,
    input  wire [7:0] uio_in,
    output wire [7:0] uio_out,
    output wire [7:0] uio_oe,
    input  wire ena,
    input  wire clk,
    input  wire rst_n
);

// Decodificador hexadecimal a 7 segmentos
    // Display de catodo comun
    // Salidas activas en alto

    function [6:0] decodificar;
        input [3:0] numero;
        begin
            case (numero)
                4'h0: decodificar = 7'b1111110;
                4'h1: decodificar = 7'b0110000;
                4'h2: decodificar = 7'b1101101;
                4'h3: decodificar = 7'b1111001;
                4'h4: decodificar = 7'b0110011;
                4'h5: decodificar = 7'b1011011;
                4'h6: decodificar = 7'b1011111;
                4'h7: decodificar = 7'b1110000;
                4'h8: decodificar = 7'b1111111;
                4'h9: decodificar = 7'b1111011;
                4'hA: decodificar = 7'b1110111;
                4'hB: decodificar = 7'b0011111;
                4'hC: decodificar = 7'b1001110;
                4'hD: decodificar = 7'b0111101;
                4'hE: decodificar = 7'b1001111;
                4'hF: decodificar = 7'b1000111;
                default: decodificar = 7'b0000000;
            endcase
        end
    endfunction

    // Salidas del display
    assign uo_out[6:0] = decodificar(ui_in[3:0]);

    // Pin de salida no utilizado
    assign uo_out[7] = 1'b0;

    // Entradas/salidas bidireccionales no utilizadas
    assign uio_out = 8'b00000000;
    assign uio_oe  = 8'b00000000;

endmodule

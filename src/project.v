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

    // Entradas binarias
    wire A = ui_in[3];
    wire B = ui_in[2];
    wire C = ui_in[1];
    wire D = ui_in[0];

    // Salidas de los siete segmentos
    wire a, b, c, d, e, f, g;

    // Segmento a
    assign a = (B & C) | (A & ~D) |
               (C & ~A) | (~B & ~D) |
               (B & D & ~A) |
               (A & ~B & ~C);

    // Segmento b
    assign b = (~A & ~B) | (~B & ~D) |
               (A & D & ~C) |
               (C & D & ~A) |
               (~A & ~C & ~D);

    // Segmento c
    assign c = (A & ~B) | (B & ~A) |
               (D & ~A) | (D & ~C) |
               (~A & ~C);

    // Segmento d
    assign d = (A & ~C) |
               (B & C & ~D) |
               (B & D & ~C) |
               (C & D & ~B) |
               (~A & ~B & ~D);

    // Segmento e
    assign e = (A & B) | (A & C) |
               (C & ~D) | (~B & ~D);

    // Segmento f
    assign f = (A & C) | (A & ~B) |
               (B & ~D) | (~C & ~D) |
               (B & ~A & ~C);

    // Segmento g
    assign g = (A & D) | (A & ~B) |
               (C & ~B) | (C & ~D) |
               (B & ~A & ~C);

    // Orden: a,b,c,d,e,f,g
    assign uo_out[6:0] = {a,b,c,d,e,f,g};

    // Pin de salida no utilizado
    assign uo_out[7] = 1'b0;

    // Pines bidireccionales sin utilizar
    assign uio_out = 8'b00000000;
    assign uio_oe  = 8'b00000000;

endmodule

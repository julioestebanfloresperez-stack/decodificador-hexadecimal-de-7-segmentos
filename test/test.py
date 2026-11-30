import cocotb
from cocotb.triggers import Timer

@cocotb.test()
async def test_project(dut):

    dut.ena.value = 1
    dut.ui_in.value = 0
    dut.uio_in.value = 0

    # Tabla de verdad del display de 7 segmentos
    valores = {
        0x0: 0x7E,
        0x1: 0x30,
        0x2: 0x6D,
        0x3: 0x79,
        0x4: 0x33,
        0x5: 0x5B,
        0x6: 0x5F,
        0x7: 0x70,
        0x8: 0x7F,
        0x9: 0x7B,
        0xA: 0x77,
        0xB: 0x1F,
        0xC: 0x4E,
        0xD: 0x3D,
        0xE: 0x4F,
        0xF: 0x47
    }

    # Probar los 16 valores hexadecimales
    for entrada, salida_esperada in valores.items():

        dut.ui_in.value = entrada

        await Timer(1, unit="ns")

        salida = int(dut.uo_out.value) & 0x7F

        assert salida == salida_esperada, (
            f"Error en entrada {entrada:X}: "
            f"esperado {salida_esperada:07b}, "
            f"obtenido {salida:07b}"
        )

    dut._log.info("Todas las pruebas del decodificador fueron exitosas")

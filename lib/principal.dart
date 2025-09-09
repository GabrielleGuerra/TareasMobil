import 'package:flutter/material.dart';
import 'package:app1920/constantes.dart' as cons;
import 'dart:math';

class Principal extends StatefulWidget {
  const Principal({super.key});

  @override
  State<Principal> createState() => _PrincipalState();
}

class _PrincipalState extends State<Principal> {
  List<Color> colors = List.generate(24, (index) => _randomColor());

  static Color _randomColor() {
    final Random random = Random();
    return Color(0xFF000000 + random.nextInt(0x00FFFFFF));
  }

  // cuando le pico un cuadrito
  void onBlockTap(int row, int col, int index) {
    setState(() {
      if (row == 0) {
        // Fila 1: cambia solo el bloque tocado
        colors[index] = _randomColor();
      } else if (row == 2) {
        // Fila 3: invertir toda la fila 1 con 4 y 2 con 3
        int first = row * 4;
        int second = first + 1;
        int third = first + 2;
        int fourth = first + 3;

        Color temp = colors[first];
        colors[first] = colors[fourth];
        colors[fourth] = temp;

        temp = colors[second];
        colors[second] = colors[third];
        colors[third] = temp;
      } else if (row == 4 && col == 0) {
        // Fila 5: todos aleatorios
        for (int c = 0; c < 4; c++) {
          colors[row * 4 + c] = _randomColor();
        }
      }
      // Filas 2, 4 y 6 no hacen nada
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: List.generate(6, (row) {
          return Expanded(
            flex: 2,
            child: Row(
              children: List.generate(4, (col) {
                int index = row * 4 + col;

                // Colores fijos para filas 2, 4 y 6
                Color color;
                if (row == 1 || row == 3 || row == 5) {
                  List<List<Color>> fixedRows = [
                    [cons.negro, cons.negro, cons.negro, cons.negro], // fila 2
                    [
                      cons.blanco,
                      cons.blanco,
                      cons.blanco,
                      cons.blanco,
                    ], // fila 4
                    [cons.gris, cons.gris, cons.gris, cons.gris], // fila 6
                  ];
                  int fixedIndex = (row ~/ 2) - 0;
                  color = fixedRows[fixedIndex][col];
                } else {
                  // Colores aleatorios
                  color = colors[index];
                }

                return Expanded(
                  flex: 3,
                  child: InkWell(
                    onTap: () => onBlockTap(row, col, index),
                    child: Container(
                      decoration: BoxDecoration(
                        color: color,
                        borderRadius: BorderRadius.circular(6),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.25),
                            blurRadius: 4,
                            offset: const Offset(2, 2),
                          ),
                        ],
                      ),
                      child: Center(
                        child: Text(
                          '${row + 1}-${col + 1}',
                          style: TextStyle(
                            color: color.computeLuminance() > 0.5
                                ? Colors.black
                                : Colors.white,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ),
                  ),
                );
              }),
            ),
          );
        }),
      ),
    );
  }
}

import 'package:flutter/material.dart';

class CalculadoraScreen extends StatefulWidget {
  const CalculadoraScreen({super.key});

  @override
  State<CalculadoraScreen> createState() => _CalculadoraScreenState();
}

class _CalculadoraScreenState extends State<CalculadoraScreen> {
  String _display = '0';
  String _operando1 = '';
  String _operando2 = '';
  String _operador = '';
  bool _nuevoNumero = true;

  void _presionarBoton(String valor) {
    if (valor == 'calc') return;
    setState(() {
      if (valor == 'AC') {
        _display = '0';
        _operando1 = '';
        _operando2 = '';
        _operador = '';
        _nuevoNumero = true;
      } else if (valor == '+' || valor == '-' || valor == '×' || valor == '÷') {
        _operando1 = _display;
        _operador = valor;
        _nuevoNumero = true;
      } else if (valor == '=') {
        _operando2 = _display;
        _calcular();
        _nuevoNumero = true;
      } else if (valor == '±' || valor == '+/-') {
        if (_display != '0') {
          if (_display.startsWith('-')) {
            _display = _display.substring(1);
          } else {
            _display = '-$_display';
          }
        }
      } else if (valor == '%') {
        double numero = double.parse(_display.replaceAll(',', '.'));
        _display = (numero / 100).toString().replaceAll('.', ',');
      } else if (valor == ',' || valor == '.') {
        if (!_display.contains('.') && (!_display.contains(','))) {
          _display += ',';
        }
      } else {
        if (_nuevoNumero) {
          _display = valor;
          _nuevoNumero = false;
        } else {
          _display += valor;
        }
      }
    });
  }

  void _calcular() {
    double num1 = double.parse(_operando1.replaceAll(',', '.'));
    double num2 = double.parse(_operando2.replaceAll(',', '.'));
    double resultado = 0;

    switch (_operador) {
      case '+':
        resultado = num1 + num2;
        break;
      case '-':
        resultado = num1 - num2;
        break;
      case '×':
        resultado = num1 * num2;
        break;
      case '÷':
        resultado = num2 != 0 ? num1 / num2 : 0;
        break;
    }

    _display = resultado.toString().replaceAll('.', ',');
    if (_display.endsWith(',0')) {
      _display = _display.substring(0, _display.length - 2);
    }
    _operador = '';
  }

  Widget _construirBoton(String texto, {Color? color, Color? colorTexto, IconData? icono}) {
    return Expanded(
      child: AspectRatio(
        aspectRatio: 1,
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: ElevatedButton(
            onPressed: () => _presionarBoton(texto),
            style: ElevatedButton.styleFrom(
              backgroundColor: color ?? const Color(0xFF2A2E35),
              foregroundColor: colorTexto ?? Colors.white,
              padding: EdgeInsets.zero,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(24),
              ),
              elevation: 2,
            ),
            child: icono != null
                ? Icon(icono, size: 28, color: colorTexto ?? Colors.white)
                : Text(
                    texto,
                    style: const TextStyle(fontSize: 28, fontWeight: FontWeight.w500),
                  ),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF1E1E24),
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              flex: 3,
              child: Container(
                alignment: Alignment.bottomRight,
                padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 24),
                child: Text(
                  _display,
                  style: const TextStyle(
                    fontSize: 72,
                    fontWeight: FontWeight.w300,
                    color: Colors.white,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            ),
            Expanded(
              flex: 6,
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16.0),
                child: Column(
                  children: [
                    Expanded(
                      child: Row(
                        children: [
                          _construirBoton('AC', color: const Color(0xFF393E46), colorTexto: const Color(0xFF00ADB5)),
                          _construirBoton('+/-', color: const Color(0xFF393E46), colorTexto: const Color(0xFF00ADB5)),
                          _construirBoton('%', color: const Color(0xFF393E46), colorTexto: const Color(0xFF00ADB5)),
                          _construirBoton('÷', color: const Color(0xFF00ADB5), colorTexto: Colors.white),
                        ],
                      ),
                    ),
                    Expanded(
                      child: Row(
                        children: [
                          _construirBoton('7'),
                          _construirBoton('8'),
                          _construirBoton('9'),
                          _construirBoton('×', color: const Color(0xFF00ADB5), colorTexto: Colors.white),
                        ],
                      ),
                    ),
                    Expanded(
                      child: Row(
                        children: [
                          _construirBoton('4'),
                          _construirBoton('5'),
                          _construirBoton('6'),
                          _construirBoton('-', color: const Color(0xFF00ADB5), colorTexto: Colors.white),
                        ],
                      ),
                    ),
                    Expanded(
                      child: Row(
                        children: [
                          _construirBoton('1'),
                          _construirBoton('2'),
                          _construirBoton('3'),
                          _construirBoton('+', color: const Color(0xFF00ADB5), colorTexto: Colors.white),
                        ],
                      ),
                    ),
                    Expanded(
                      child: Row(
                        children: [
                          _construirBoton('calc', icono: Icons.calculate_outlined, color: const Color(0xFF181A1F)),
                          _construirBoton('0'),
                          _construirBoton(','),
                          _construirBoton('=', color: const Color(0xFF00ADB5), colorTexto: Colors.white),
                        ],
                      ),
                    ),
                    const SizedBox(height: 16),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

import 'package:flutter/material.dart';
import 'package:menu_interativo/constants/nome_preco.dart';

class BotaoQuant extends StatefulWidget {
  final double valorLanche;

  const BotaoQuant({super.key,     
    this.valorLanche = 0
    });

  @override
  State<BotaoQuant> createState() => _BotaoQuantState();
}

class _BotaoQuantState extends State<BotaoQuant> {
  late double _quant = 0;
  late double _valorParaSoma = 0;
  double _valorLanche = 0;




  @override
  void initState() {
    super.initState();
    _valorLanche = widget.valorLanche;
  }


  void _valorTotalCadaItem() {
    setState(() {
      _valorParaSoma = _valorLanche * _quant;
      
    });
  }


  void _increment() {
    setState(() {
      _quant++;
      somando_lanches.add(_valorLanche);
      
    });
  }

  void _decrement() {
    setState(() {
      if (_quant > 0) {
        _quant--;
        somando_lanches.removeWhere((valor) => valor == _valorLanche);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [

        
        IconButton(
          onPressed: () {
            _decrement();
            _valorTotalCadaItem();
          },
          icon: Icon(Icons.remove_circle),
        ),

        Text(_quant.toString(), style: TextStyle(fontSize: 20)),

        IconButton(
          onPressed: () {
            _increment();
            _valorTotalCadaItem();
          },
          icon: Icon(Icons.add_circle),
        ),

        Text(_valorParaSoma.toString(), style: TextStyle(fontSize: 20)),
        Text(somando_lanches.toString()),
        //Text(somando_lanches.fold(),
      ],
    );
  }
}
/*var lista =;
var contagem = <int, int>{};
int limite = 2; // Máximo de 2 vezes cada

var resultado = lista.where((item) {
  contagem[item] = (contagem[item] ?? 0) + 1;
  return contagem[item]! <= limite;
}).toList(); 
// Resultado: [1, 2, 2, 3, 4, 4]
*/

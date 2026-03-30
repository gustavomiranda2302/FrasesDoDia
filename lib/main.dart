import 'package:aula_cinco/teladois.dart';
import 'package:flutter/material.dart';
//PRA ENTREGAR, CRIAR UMA BRANCH DO REPO https://github.com/PatrickIssl/FrasesDoDia/blob/Input-dados/lib/main.dart
void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'App de Cadastro',
      theme: ThemeData(

        colorScheme: .fromSeed(seedColor: Colors.indigo),
      ),
      home: const MyHomePage(title: 'App de Cadastro'),
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});


  final String title;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  final _cont = TextEditingController();
  final _cont2 = TextEditingController();
  final _cont3 = TextEditingController();


  String _campoNome = '';
  int? _idade;
  DateTime? data;
  bool _check = false;
  String idadeTexto = '';
  String? _estadoCivil;
  mostrarData() async{
    DateTime? novadata = await showDatePicker(
        context: context,
        firstDate: DateTime(2010),
        lastDate: DateTime.now(),

    );
    setState(() {
      data = novadata;
    });



  }
  void _erro(String msg){
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
          content: Text(msg),
      backgroundColor: Colors.red,
        duration: const Duration(seconds: 2),
      )

    );
  }


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(

        backgroundColor: Theme.of(context).colorScheme.inversePrimary,

        title: Text(widget.title),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: .center,
          children: [
          Container(
            width: 250,
            padding: const EdgeInsets.all(8),
            child: TextField(
              controller: _cont,
              decoration: InputDecoration(
                labelText:"Insira seu nome",
                border: OutlineInputBorder(),
              ) ,
              onSubmitted: (valor){
                setState(() {
                  _campoNome = valor;
                });
                print("Texto atual: $valor");
            },

            ),
      ),
            Container(
              width: 250,
              padding: const EdgeInsets.all(8),
              child: TextField(
                controller: _cont2,
                keyboardType: .number,
                decoration: InputDecoration(
                  labelText: "Insira sua idade",
                  border: OutlineInputBorder(),
                ),
                onSubmitted: (_idade){
                  setState(() {
                  });
                  print("idade: $_idade");
                },
              ),
            ),

            Container(
              padding: const EdgeInsets.all(8),
              child: ElevatedButton(onPressed: mostrarData,
                  child: Text(
                    data == null ?"selecione sua data de nascimento" : "${data!.day}/${data!.month}/${data!.year}",
                  ),
            ),
            ),
            Container(
              padding: const EdgeInsets.all(8),
              child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
              children:[
                CheckboxListTile(
                title: const Text("concordo com os termos e condicoes"),
                  value: _check,
                  onChanged: (bool? newValue){
                    setState(() {
                      _check = newValue ?? false;
                    });
                  }
              ),
        ]
            ),
              ),
            DropdownButton(
              hint: Text("Seu estado civil"),
              items: ['solteiro', 'casado', 'viuvo']
                  .map((String valor) {
                return DropdownMenuItem<String>(
                  value: valor,
                  child: Text(valor),
                );
              }).toList(),
              onChanged: (valor){
                setState(() {
                  _estadoCivil = valor;
                });
              },
            ),
            ElevatedButton(onPressed:(){
              _campoNome = _cont.text;
              String idadeTexto = _cont2.text;
              setState(() {
              });
              if(idadeTexto.isEmpty){
                _erro("idade nao pode ser vazia");
                return;
              }
              _idade = int.tryParse(idadeTexto) ?? 0;
              if (! _check){
                _erro("voce precisa aceitar os termos e condicoes");
                return;
              }

              if( _idade == null || _idade! < 0){
                _erro("idade nao pode ser negativa");
                return;
              }
              if(_campoNome.isEmpty){
                _erro("Insira seu nome");
                return;
              }
              if (_estadoCivil == null) {
                _erro("Selecione seu estado civil");
                return;
              }
              if (data == null) {
                _erro("Por favor, selecione sua data de nascimento");
                return;
              }

              Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => teladois(_campoNome, _idade, data , _check, _estadoCivil!)),
              );
            },
              child: const Text("Enviar dados"),
            )
          ],
        ),
      ),

    );
  }
}

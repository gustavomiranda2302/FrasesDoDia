import 'package:flutter/material.dart';

class teladois extends StatefulWidget {
  final String campoNome;
  final int? idade;
  final DateTime? data;
  final bool check;
  final String estadoCivil;


  const teladois(this.campoNome ,this.idade ,this.data, this.check ,this.estadoCivil,{super.key});

  @override
  State<teladois> createState() => _teladoisState();
}

class _teladoisState extends State<teladois> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Seus Dados:")),
      body: Center(
        child: Column(
          mainAxisAlignment: .spaceEvenly,
          children: [
            Text("Seu nome: ${widget.campoNome}"),
            Text("Sua idade ${widget.idade}"),
            Text("Sua data de nascimento: ${widget.data!.day.toString()}/${widget.data!.month.toString()}/${widget.data!.year}"),
            Text("Concordo com os termos e condicoes: ${widget.check}"),
            Text("Estado Civil: ${widget.estadoCivil}"),
          ],
        ),
      ),

    );
  }
}

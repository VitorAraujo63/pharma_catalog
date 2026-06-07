import 'package:flutter/material.dart';
import 'package:pharma_catalog/data_access_object.dart';
import 'package:pharma_catalog/edit_medicine_screen.dart';
import 'package:pharma_catalog/remedio.dart';
import 'package:pharma_catalog/tela_catalog.dart';

class RemedioDetailScreen extends StatefulWidget {
  Remedio remedio;

  RemedioDetailScreen({super.key, required this.remedio});

  @override
  State<StatefulWidget> createState() {
    return _RemedioDetailScreenState();
  }
}

class _RemedioDetailScreenState extends State<RemedioDetailScreen> {
  List<Remedio> _remedios = [];

  void _atualizarLista() async {
    final remedios = await DataAccessObject.listarRemedios();
    setState(() {
      _remedios = remedios;
    });
  }

  Future<bool> _excluirRemedio(Remedio remedio) async {
    final resultado = await DataAccessObject.excluirRemedio(remedio);
    _atualizarLista();
    return resultado;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.remedio.nome),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
      ),
      body: Center(
        child: SizedBox(
          width: 360,
          child: Card(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              mainAxisSize: MainAxisSize.min,
              children: [
                widget.remedio.imagem.isNotEmpty
                    ? Image.network(widget.remedio.imagem, width: 250, fit: BoxFit.contain)
                    : const Icon(Icons.medication, size: 120),
                Divider(height: 20, thickness: 2),
                Text(
                  widget.remedio.nome,
                  style: TextStyle(
                    fontSize: 25,
                    fontWeight: FontWeight.bold,
                    color: Colors.blueAccent.shade700,
                  ),
                ),
                Text(
                  widget.remedio.descricao,
                  style: TextStyle(fontSize: 15),
                  textAlign: TextAlign.center,
                ),
                SizedBox(height: 40),
                SizedBox(
                  width: double.infinity,
                  child: Padding(
                    padding: const EdgeInsets.only(right: 12.0),
                    child: Text(
                      "R\$ ${widget.remedio.preco.toStringAsFixed(2)}",
                      style: TextStyle(
                        fontSize: 30,
                        fontWeight: FontWeight.bold,
                      ),
                      textAlign: TextAlign.end,
                    ),
                  ),
                ),
                SizedBox(height: 50),
                FilledButton(
                  onPressed: () {
                    Navigator.push(context, MaterialPageRoute(builder: (context) => EditMedicineScreen(remedio: widget.remedio))).then((value) => _atualizarLista());
                  },
                  child: Text("Editar produto"),
                  style: FilledButton.styleFrom(
                    backgroundColor: Colors.blue.shade700,
                  ),
                ),
                FilledButton(
                  onPressed: () {
                    _excluirRemedio(widget.remedio);
                    _atualizarLista();
                    Navigator.pop(context);
                  },
                  child: Text("Excluir produto"),
                  style: FilledButton.styleFrom(
                    backgroundColor: Colors.red.shade700,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

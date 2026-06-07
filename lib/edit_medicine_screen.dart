import 'package:flutter/material.dart';
import 'package:pharma_catalog/data_access_object.dart';
import 'package:pharma_catalog/remedio.dart';
import 'package:pharma_catalog/tela_catalog.dart';

class EditMedicineScreen extends StatefulWidget {
  Remedio remedio;

  EditMedicineScreen({super.key, required this.remedio});

  @override
  State<StatefulWidget> createState() {
    return _EditMedicineScreenState();
  }
}

class _EditMedicineScreenState extends State<EditMedicineScreen> {
  List<Remedio> _remedios = [];

  var nomeController = TextEditingController();
  var descricaoController = TextEditingController();
  var precoController = TextEditingController();
  var imagemController = TextEditingController();

  void _atualizarLista() async {
    final remedios = await DataAccessObject.listarRemedios();
    setState(() {
      _remedios = remedios;
    });
  }

  Future<int> _alterarRemedio(Remedio remedio) async {
    final id = await DataAccessObject.alterarRemedio(remedio);
    _atualizarLista();
    return id;
  }

  @override
  void initState() {
    super.initState();
    nomeController.text = widget.remedio.nome;
    descricaoController.text = widget.remedio.descricao;
    precoController.text = widget.remedio.preco.toString();
    imagemController.text = widget.remedio.imagem;
  }

  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Editar remédio"),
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
                Image.network(widget.remedio.imagem, width:250),
                SizedBox(height: 20,),
                TextField(
                  controller: nomeController,
                  decoration: InputDecoration(
                    labelText: "Nome",
                    border: OutlineInputBorder(),
                  ),
                ),
                SizedBox(height: 20),
                TextField(
                  controller: descricaoController,
                  decoration: InputDecoration(
                    labelText: "Descrição",
                    border: OutlineInputBorder(),
                  ),
                ),
                SizedBox(height: 20),
                TextField(
                  controller: precoController,
                  decoration: InputDecoration(
                    labelText: "Preço",
                    border: OutlineInputBorder(),
                  ),
                ),
                SizedBox(height: 20),
                TextField(
                  controller: imagemController,
                  decoration: InputDecoration(
                    labelText: "URL da imagem",
                    border: OutlineInputBorder(),
                  ),
                ),
                SizedBox(height: 20),
                FilledButton(
                  onPressed: () {
                    if (nomeController.text.isNotEmpty &&
                        descricaoController.text.isNotEmpty &&
                        precoController.text.isNotEmpty) {
                      Remedio remedio = Remedio(
                        id: widget.remedio.id,
                        nome: nomeController.text,
                        descricao: descricaoController.text,
                        preco: double.parse(precoController.text),
                        imagem: imagemController.text,
                      );
                      _alterarRemedio(remedio);
                      
                    }
                    Navigator.push(context,
                    MaterialPageRoute(
                      builder: (context) => TelaCatalog(),
                    )).then((value) => _atualizarLista());
                  },
                  child: Text("Editar remédio"),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

import 'package:pharma_catalog/remedio.dart';
import 'package:sqflite/sqflite.dart' as sql;

class DataAccessObject {
  static Future<void> criarTabelas(sql.Database database) async {
    await database.execute("""
  CREATE TABLE IF NOT EXISTS remedios(
    id INTEGER PRIMARY KEY AUTOINCREMENT NOT NULL,
    nome TEXT NOT NULL,
    descricao TEXT,
    preco REAL NOT NULL,
    imagem TEXT
    );
  """);

    await database.execute(""" 
  INSERT INTO remedios (nome, descricao, preco, imagem) VALUES
  ("Dipirona", "Analgésico e antitérmico", 10.0, "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTA8he1_SG9bXDLaXF4YsRHmIP4CwBlKLkSnG-kFB9ORQgKnWUjr6YKNnycMV5fHuIMsrK-tb-1qCTQ-aPK9mmKiFT7N7f9rbum7mE1yM4&s=10")
  """);
  }

  static Future<sql.Database> abrirBanco() async {
    return sql.openDatabase(
      "remedios.db",
      version: 1,
      onCreate: (db, version) async {
        criarTabelas(db);
      },
    );
  }

  static Future<int> incluirRemedio(Remedio remedio) async {
    final banco = await DataAccessObject.abrirBanco();
    final valores = {
      "nome": remedio.nome,
      "descricao": remedio.descricao,
      "preco": remedio.preco,
      "imagem": remedio.imagem,
    };
    final id = await banco.insert("remedios", valores);
    return id;
  }

  static Future<List<Remedio>> listarRemedios() async {
    final banco = await DataAccessObject.abrirBanco();
    final lista = await banco.query("remedios", orderBy: "nome");
    return lista.map((map) => Remedio.fromMap(map)).toList();
  }

  static Future<int> alterarRemedio(Remedio remedio) async {
    final banco = await DataAccessObject.abrirBanco();
    final valores = {
      "nome": remedio.nome,
      "descricao": remedio.descricao,
      "preco": remedio.preco,
      "imagem": remedio.imagem,
    };
    final id = await banco.update("remedios", valores, where: "id = ?", whereArgs: [remedio.id]);
    return id;
  }

  static Future<bool> excluirRemedio(Remedio remedio) async {
    final banco = await DataAccessObject.abrirBanco();
    try {
      await banco.delete("remedios", where: "id = ?", whereArgs: [remedio.id]);
      return true;
    } catch (e) {
      print("Erro ao excluir remédio: $e");
      return false;
    }
  }
}

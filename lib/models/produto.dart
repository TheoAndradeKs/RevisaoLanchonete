//Esse arquivo esta dentro da pasta models, models nada mais e onde iremos guardar as classes

import 'package:flutter/material.dart';

//Essa classe representa os dados de um produto
//ELA NAO DESENHA NADA NA TELA, ELA APENAS "GUARDA" INFORMAÇÕES
class Produto {
  final String nome;
  final String descricao;
  final String preco;

  Produto(
    this.nome,
    this.descricao,
    this.preco,
  );
}

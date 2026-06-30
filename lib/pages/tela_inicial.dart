import 'package:flutter/material.dart';
import '../models/produto.dart';
import '../widgets/card_produto.dart';
import 'tela_detalhes.dart';
import 'tela_pedido.dart';

class TelaInicial extends StatelessWidget {
  const TelaInicial({super.key});

  @override
  Widget build(BuildContext context) {
    final produtos = [
      Produto('X-Burguer', 'Pão, carne, queijo e molho especial.', 'R\$ 18,00'),
      Produto('Batata Frita', 'Porção individual crocante.', 'R\$ 12,00'),
      Produto('Suco Natural', 'Suco gelado da fruta.', 'R\$ 8,00'),
      Produto('Combo Especial', 'X-Burguer, batata e suco.', 'R\$ 28,00'),
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text('Bem vindo a Lanchonete Express'),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 4),
            const Text('Escolha um produto do nosso cardápio.'),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => const TelaPedido()),
                );
              },
              child: const Text('Fazer Pedido'),
            ),
            ...produtos.map(
              (p) => CardProduto(
                nome: p.nome,
                preco: p.preco,
                descricao: p.descricao,
                aoClicar: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => TelaDetalhes(produto: p),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}

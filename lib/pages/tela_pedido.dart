import 'package:flutter/material.dart';

class TelaPedido extends StatefulWidget {
  const TelaPedido({super.key});

  @override
  State<TelaPedido> createState() => _TelaPedidoState();
}

class _TelaPedidoState extends State<TelaPedido> {
  final TextEditingController _nomeController = TextEditingController();
  final TextEditingController _produtoController = TextEditingController();
  final TextEditingController _observacaoController = TextEditingController();

  int _contadorPedidos = 0;

  @override
  void dispose() {
    _nomeController.dispose();
    _produtoController.dispose();
    _observacaoController.dispose();
    super.dispose();
  }

  void _enviarPedido() {
    final nome = _nomeController.text.trim();
    final produto = _produtoController.text.trim();

    if (nome.isEmpty || produto.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Por favor, preencha o nome e o produto.'),
          backgroundColor: Colors.red,
        ),
      );
      return;
    }

    setState(() {
      _contadorPedidos++;
    });

    _nomeController.clear();
    _produtoController.clear();
    _observacaoController.clear();

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Pedido enviado com sucesso!'),
        backgroundColor: Colors.green,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Fazer Pedido'),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.orange.shade50,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: Colors.orange.shade200),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(Icons.receipt_long, color: Colors.orange),
                  const SizedBox(width: 8),
                  Text(
                    'Pedidos enviados: $_contadorPedidos',
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: Colors.orange,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 28),
            TextField(
              controller: _nomeController,
              decoration: InputDecoration(
                labelText: 'Nome do cliente *',
                prefixIcon: const Icon(Icons.person),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
            ),
            const SizedBox(height: 16),
            TextField(
              controller: _produtoController,
              decoration: InputDecoration(
                labelText: 'Produto desejado *',
                prefixIcon: const Icon(Icons.fastfood),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
            ),
            const SizedBox(height: 16),
            TextField(
              controller: _observacaoController,
              maxLines: 3,
              decoration: InputDecoration(
                labelText: 'Observação (opcional)',
                prefixIcon: const Icon(Icons.note),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
            ),
            const SizedBox(height: 28),
            ElevatedButton.icon(
              onPressed: _enviarPedido,
              icon: const Icon(Icons.send),
              label: const Text('Enviar Pedido'),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.orange,
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(vertical: 14),
                textStyle: const TextStyle(fontSize: 16),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

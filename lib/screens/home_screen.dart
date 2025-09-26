import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/cart_provider.dart';
import '../models/destination.dart';

class HomeScreen extends StatelessWidget {
  HomeScreen({super.key});

  // Lista de destinos
  final List<Destination> destinos = [
    Destination(id: '1', nome: 'Angra dos Reis', imagem: 'assets/images/angra.jpg', diaria: 384, perPerson: 70),
    Destination(id: '2', nome: 'Jericoacoara', imagem: 'assets/images/jericoacoara.jpg', diaria: 571, perPerson: 75),
    Destination(id: '3', nome: 'Arraial do Cabo', imagem: 'assets/images/arraial.jpg', diaria: 534, perPerson: 65),
    Destination(id: '4', nome: 'Florianópolis', imagem: 'assets/images/florianopolis.jpg', diaria: 348, perPerson: 85),
    Destination(id: '5', nome: 'Madri', imagem: 'assets/images/madri.jpg', diaria: 401, perPerson: 85),
    Destination(id: '6', nome: 'Paris', imagem: 'assets/images/paris.jpg', diaria: 546, perPerson: 95),
    Destination(id: '7', nome: 'Orlando', imagem: 'assets/images/orlando.jpg', diaria: 616, perPerson: 105),
    Destination(id: '8', nome: 'Las Vegas', imagem: 'assets/images/lasvegas.jpg', diaria: 504, perPerson: 110),
    Destination(id: '9', nome: 'Roma', imagem: 'assets/images/roma.jpg', diaria: 478, perPerson: 85),
    Destination(id: '10', nome: 'Chile', imagem: 'assets/images/chile.jpg', diaria: 446, perPerson: 95),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('S&M Hotel'),
        backgroundColor: Colors.indigo,
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: destinos.length,
        itemBuilder: (context, index) {
          return DestinoWidget(destino: destinos[index]);
        },
      ),
    );
  }
}

class DestinoWidget extends StatefulWidget {
  final Destination destino;

  const DestinoWidget({super.key, required this.destino});

  @override
  State<DestinoWidget> createState() => _DestinoWidgetState();
}

class _DestinoWidgetState extends State<DestinoWidget> {
  int nDiarias = 0;
  int nPessoas = 0;
  double total = 0;

  // Incrementa o número de diárias e atualiza o total
  void incrementarDiarias() {
    setState(() {
      nDiarias++;
      _calcularTotal();
    });
  }

  // Incrementa o número de pessoas e atualiza o total
  void incrementarPessoas() {
    setState(() {
      nPessoas++;
      _calcularTotal();
    });
  }

  // Limpa os campos e zera o total
  void limparCampos() {
    setState(() {
      nDiarias = 0;
      nPessoas = 0;
      total = 0;
    });
  }

  // Calcula o total baseado em diárias e pessoas
  void _calcularTotal() {
    total = (nDiarias * widget.destino.diaria.toDouble()) + (nPessoas * widget.destino.perPerson.toDouble());

  }

  // Atualiza o CartProvider com os valores calculados
  void calcularTotal(BuildContext context) {
    _calcularTotal();

    final cart = Provider.of<CartProvider>(context, listen: false);
    if (!cart.items.any((item) => item.dest.id == widget.destino.id)) {
      cart.addDestination(widget.destino);
    }
    cart.updateNights(widget.destino.id, nDiarias);
    cart.updatePeople(widget.destino.id, nPessoas);
   
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 20),
      padding: const EdgeInsets.all(16),
      height: 250,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        color: Colors.grey[200],
      ),
      child: Column(
        children: [
          Image.asset(widget.destino.imagem, height: 100, fit: BoxFit.cover),
          const SizedBox(height: 8),
          Text(widget.destino.nome, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
          Text('Diária: R\$ ${widget.destino.diaria} - R\$ ${widget.destino.perPerson} por pessoa'),
          const SizedBox(height: 8),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              ElevatedButton(
                onPressed: incrementarDiarias,
                child: Text('Diárias: $nDiarias'),
              ),
              ElevatedButton(
                onPressed: incrementarPessoas,
                child: Text('Pessoas: $nPessoas'),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              ElevatedButton(
                onPressed: () => calcularTotal(context),
                child: const Text('Calcular'),
              ),
              ElevatedButton(
                onPressed: limparCampos,
                child: const Text('Limpar'),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Text(
            'Total: R\$ ${total.toStringAsFixed(2)}',
            style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
          ),
        ],
      ),
    );
  }
}

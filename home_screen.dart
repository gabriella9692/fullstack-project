
import 'package:flutter/material.dart';
import '../models/item_model.dart';
import 'item_detail_screen.dart';
import 'add_item_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final List<Item> _items = [
    Item(id: '1', title: 'Furadeira Bosch', category: 'Ferramentas',
        description: 'Furadeira de impacto, perfeita para pequenos reparos em casa.',
        owner: 'Ana Paula', available: true),
    Item(id: '2', title: 'Livros de Design', category: 'Livros',
        description: 'Coleção de livros sobre UI/UX, branding e tipografia.',
        owner: 'Carlos M.', available: true),
    Item(id: '3', title: 'Câmera Canon T7', category: 'Eletrônicos',
        description: 'DSLR ideal para fotografia e vídeo. Acompanha lente 18-55mm.',
        owner: 'Fernanda R.', available: false),
    Item(id: '4', title: 'Bicicleta de Passeio', category: 'Esportes',
        description: 'Aro 26, boa para trilhas leves e passeios no parque.',
        owner: 'João S.', available: true),
  ];

  String _search = '';
  String _filter = 'Todos';
  final _categories = ['Todos', 'Ferramentas', 'Livros', 'Eletrônicos', 'Esportes'];

  List<Item> get _filtered => _items.where((i) {
        final matchSearch = i.title.toLowerCase().contains(_search.toLowerCase());
        final matchCat = _filter == 'Todos' || i.category == _filter;
        return matchSearch && matchCat;
      }).toList();

  @override
  Widget build(BuildContext ctx) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F5F5),
      appBar: AppBar(
        backgroundColor: const Color(0xFF7AA65A),
        foregroundColor: Colors.white,
        title: const Text('Compartilhê',
            style: TextStyle(fontWeight: FontWeight.bold)),
        actions: [
          IconButton(icon: const Icon(Icons.person_outline), onPressed: () {}),
        ],
      ),
      body: Column(
        children: [
          // Search bar
          Container(
            color: const Color(0xFF7AA65A),
            padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
            child: TextField(
              onChanged: (v) => setState(() => _search = v),
              decoration: InputDecoration(
                hintText: 'Buscar itens...',
                prefixIcon: const Icon(Icons.search, color: Color(0xFF7AA65A)),
                filled: true,
                fillColor: Colors.white,
                border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    borderSide: BorderSide.none),
              ),
            ),
          ),

          // Category filter
          SizedBox(
            height: 48,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
              itemCount: _categories.length,
              itemBuilder: (_, i) {
                final sel = _categories[i] == _filter;
                return GestureDetector(
                  onTap: () => setState(() => _filter = _categories[i]),
                  child: Container(
                    margin: const EdgeInsets.only(right: 8),
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    decoration: BoxDecoration(
                      color: sel ? const Color(0xFF7AA65A) : Colors.white,
                      borderRadius: BorderRadius.circular(20),
                      border: Border.all(color: const Color(0xFF7AA65A)),
                    ),
                    alignment: Alignment.center,
                    child: Text(_categories[i],
                        style: TextStyle(
                            color: sel ? Colors.white : const Color(0xFF7AA65A),
                            fontWeight: FontWeight.w600,
                            fontSize: 13)),
                  ),
                );
              },
            ),
          ),

          // Items grid
          Expanded(
            child: _filtered.isEmpty
                ? const Center(child: Text('Nenhum item encontrado.'))
                : GridView.builder(
                    padding: const EdgeInsets.all(16),
                    gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: 2,
                        crossAxisSpacing: 12,
                        mainAxisSpacing: 12,
                        childAspectRatio: 0.82),
                    itemCount: _filtered.length,
                    itemBuilder: (_, i) => _ItemCard(
                      item: _filtered[i],
                      onTap: () => Navigator.push(ctx,
                          MaterialPageRoute(
                              builder: (_) => ItemDetailScreen(item: _filtered[i]))),
                    ),
                  ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () async {
          final newItem = await Navigator.push<Item>(
              ctx, MaterialPageRoute(builder: (_) => const AddItemScreen()));
          if (newItem != null) setState(() => _items.add(newItem));
        },
        backgroundColor: const Color(0xFF7AA65A),
        foregroundColor: Colors.white,
        icon: const Icon(Icons.add),
        label: const Text('Emprestar item'),
      ),
    );
  }
}

class _ItemCard extends StatelessWidget {
  final Item item;
  final VoidCallback onTap;
  const _ItemCard({required this.item, required this.onTap});

  @override
  Widget build(BuildContext ctx) {
    return GestureDetector(
      onTap: onTap,
      child: Card(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        elevation: 2,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Item image placeholder
            Container(
              height: 110,
              decoration: BoxDecoration(
                color: const Color(0xFFB8D89A),
                borderRadius: const BorderRadius.vertical(top: Radius.circular(16)),
              ),
              child: Stack(
                children: [
                  const Center(child: Icon(Icons.inventory_2_outlined, size: 48, color: Colors.white)),
                  Positioned(
                    top: 8, right: 8,
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                      decoration: BoxDecoration(
                        color: item.available ? Colors.green : Colors.red,
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Text(item.available ? 'Disponível' : 'Emprestado',
                          style: const TextStyle(color: Colors.white, fontSize: 10)),
                    ),
                  ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(10),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(item.title,
                      style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13),
                      maxLines: 1, overflow: TextOverflow.ellipsis),
                  const SizedBox(height: 2),
                  Text(item.category,
                      style: const TextStyle(color: Colors.grey, fontSize: 11)),
                  const SizedBox(height: 4),
                  Row(children: [
                    const Icon(Icons.person_outline, size: 12, color: Colors.grey),
                    const SizedBox(width: 4),
                    Text(item.owner,
                        style: const TextStyle(fontSize: 11, color: Colors.grey)),
                  ]),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
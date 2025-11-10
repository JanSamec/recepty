import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/shopping_list_provider.dart';

class ShoppingListPage extends StatefulWidget {
  @override
  State<ShoppingListPage> createState() => _ShoppingListPageState();
}

class _ShoppingListPageState extends State<ShoppingListPage> {
  final nameCtrl = TextEditingController();
  final amountCtrl = TextEditingController();
  final unitCtrl = TextEditingController(text: "pcs");

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<ShoppingListProvider>();

    return Scaffold(
      appBar: AppBar(
        title: Text("Nákupní seznam"),
        actions: [
          if (provider.items.isNotEmpty)
            IconButton(
              icon: Icon(Icons.delete_forever),
              onPressed: () => showDialog(
                context: context,
                builder: (_) => AlertDialog(
                  title: Text("Vymazat vše?"),
                  actions: [
                    TextButton(onPressed: () => Navigator.pop(context), child: Text("Ne")),
                    TextButton(onPressed: () { provider.clear(); Navigator.pop(context); }, child: Text("Ano")),
                  ],
                ),
              ),
            )
        ],
      ),
      body: provider.items.isEmpty
          ? Center(child: Text("Seznam je prázdný\nPřidejte položky z receptu.", textAlign: TextAlign.center))
          : ListView.builder(
              itemCount: provider.items.length,
              itemBuilder: (_, i) {
                final item = provider.items[i];
                return Dismissible(
                  key: ValueKey(item.name + item.unit),
                  onDismissed: (_) => provider.remove(i),
                  background: Container(color: Colors.red),
                  child: ListTile(
                    title: Text("${item.name}"),
                    subtitle: Text("${item.amount.toStringAsFixed(1)} ${item.unit}"),
                    trailing: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        IconButton(onPressed: () => provider.decrement(i), icon: Icon(Icons.remove)),
                        IconButton(onPressed: () => provider.increment(i), icon: Icon(Icons.add)),
                      ],
                    ),
                  ),
                );
              },
            ),
      bottomNavigationBar: Padding(
        padding: EdgeInsets.all(12),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(controller: nameCtrl, decoration: InputDecoration(labelText: "Název")),
            TextField(controller: amountCtrl, decoration: InputDecoration(labelText: "Množství"), keyboardType: TextInputType.number),
            TextField(controller: unitCtrl, decoration: InputDecoration(labelText: "Jednotka")),
            SizedBox(height: 8),
            ElevatedButton(
              child: Text("Přidat"),
              onPressed: () {
                final name = nameCtrl.text.trim();
                final amount = double.tryParse(amountCtrl.text) ?? 0;
                if (name.isEmpty || amount <= 0) return;
                provider.addManual(name, amount, unitCtrl.text.trim());
                nameCtrl.clear();
                amountCtrl.clear();
              },
            )
          ],
        ),
      ),
    );
  }
}

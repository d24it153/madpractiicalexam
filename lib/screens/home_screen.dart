import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/card_provider.dart';
import 'add_card_screen.dart';
import 'card_detail_screen.dart';
import 'package:intl/intl.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('My Loyalty Cards'),
        actions: [
          IconButton(
            icon: const Icon(Icons.sync),
            onPressed: () async {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Syncing with cloud backend... (Mock)')),
              );
              await Provider.of<CardProvider>(context, listen: false).syncData();
              if (context.mounted) {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Sync complete!')),
                );
              }
            },
          )
        ],
      ),
      body: Consumer<CardProvider>(
        builder: (context, provider, child) {
          if (provider.isLoading) {
            return const Center(child: CircularProgressIndicator());
          }

          if (provider.cards.isEmpty) {
            return const Center(
              child: Text(
                'No loyalty cards stored.\\nTap + to add one.',
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 18, color: Colors.grey),
              ),
            );
          }

          return ListView.builder(
            padding: const EdgeInsets.all(8),
            itemCount: provider.cards.length,
            itemBuilder: (context, index) {
              final card = provider.cards[index];
              final expiry = card.expirationDate;
              return Card(
                elevation: 3,
                margin: const EdgeInsets.symmetric(vertical: 8),
                child: ListTile(
                  leading: const Icon(Icons.credit_card, size: 40, color: Colors.blue),
                  title: Text(card.providerName, style: const TextStyle(fontWeight: FontWeight.bold)),
                  subtitle: Text(
                    expiry != null 
                        ? 'Expires: \${DateFormat("MMM dd, yyyy").format(expiry)}' 
                        : 'No Expiry',
                    style: TextStyle(
                      color: expiry != null && expiry.isBefore(DateTime.now()) ? Colors.red : Colors.grey[700]
                    )
                  ),
                  trailing: card.isSynced 
                      ? const Icon(Icons.cloud_done, color: Colors.green) 
                      : const Icon(Icons.cloud_off, color: Colors.orange),
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => CardDetailScreen(card: card),
                      ),
                    );
                  },
                ),
              );
            },
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => const AddCardScreen()),
          );
        },
        child: const Icon(Icons.add),
      ),
    );
  }
}

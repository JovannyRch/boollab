import 'package:flutter/material.dart';

import 'history.dart';

/// Lista del historial. Al tocar una entrada devuelve su expresión.
class HistoryScreen extends StatelessWidget {
  const HistoryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: History.instance,
      builder: (context, _) {
        final entries = History.instance.entries;
        return Scaffold(
          appBar: AppBar(
            title: const Text(
              'Historial',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
            ),
            surfaceTintColor: Colors.transparent,
            actions: [
              if (entries.isNotEmpty)
                TextButton(
                  onPressed: () async {
                    final confirmed = await showDialog<bool>(
                      context: context,
                      builder: (context) => AlertDialog(
                        title: const Text('¿Borrar todo el historial?'),
                        content: const Text(
                          'Esta acción no se puede deshacer.',
                        ),
                        actions: [
                          TextButton(
                            onPressed: () => Navigator.pop(context, false),
                            child: const Text('Cancelar'),
                          ),
                          FilledButton(
                            onPressed: () => Navigator.pop(context, true),
                            child: const Text('Borrar'),
                          ),
                        ],
                      ),
                    );
                    if (confirmed ?? false) History.instance.clear();
                  },
                  child: const Text('Borrar todo'),
                ),
            ],
          ),
          body: entries.isEmpty
              ? const Center(
                  child: Padding(
                    padding: EdgeInsets.all(32),
                    child: Text(
                      'Aquí aparecerán las expresiones que resuelvas. Se guardan automáticamente en tu teléfono.',
                      textAlign: TextAlign.center,
                      style: TextStyle(color: Color(0xFF6B7280), height: 1.5),
                    ),
                  ),
                )
              : ListView.separated(
                  padding: const EdgeInsets.symmetric(vertical: 8),
                  itemCount: entries.length,
                  separatorBuilder: (_, _) => const Divider(height: 1),
                  itemBuilder: (context, index) {
                    final entry = entries[index];
                    return Dismissible(
                      key: ValueKey(entry.date.microsecondsSinceEpoch),
                      direction: DismissDirection.endToStart,
                      background: Container(
                        color: const Color(0xFFFEE2E2),
                        alignment: Alignment.centerRight,
                        padding: const EdgeInsets.only(right: 20),
                        child: const Icon(
                          Icons.delete_outline_rounded,
                          color: Color(0xFFB91C1C),
                        ),
                      ),
                      onDismissed: (_) => History.instance.remove(entry),
                      child: ListTile(
                        title: Text(entry.expression),
                        subtitle: Text('= ${entry.result}'),
                        trailing: Text(
                          MaterialLocalizations.of(
                            context,
                          ).formatShortDate(entry.date),
                          style: const TextStyle(
                            fontSize: 12,
                            color: Color(0xFF9CA3AF),
                          ),
                        ),
                        onTap: () => Navigator.pop(context, entry.expression),
                      ),
                    );
                  },
                ),
        );
      },
    );
  }
}

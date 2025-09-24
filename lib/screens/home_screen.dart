import 'package:flutter/material.dart';
import 'tasks_screen.dart';
import 'users_screen.dart';
import 'products_screen.dart';
import 'package:provider/provider.dart';
import '../providers/theme_provider.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Provider.of<ThemeProvider>(context);
    return Scaffold(
      appBar: AppBar(title: const Text('Demo Persistência & Nuvem')),
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ElevatedButton.icon(
              icon: const Icon(Icons.list),
              label: const Text('Tarefas (SQLite)'),
              onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const TasksScreen())),
            ),
            ElevatedButton.icon(
              icon: const Icon(Icons.person_add),
              label: const Text('Usuários (Firestore)'),
              onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const UsersScreen())),
            ),
            ElevatedButton.icon(
              icon: const Icon(Icons.store),
              label: const Text('Produtos (Supabase)'),
              onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const ProductsScreen())),
            ),
            SwitchListTile(
              title: const Text('Usar modo escuro'),
              value: theme.isDark,
              onChanged: (v) => theme.setDark(v),
            ),
          ],
        ),
      ),
    );
  }
}

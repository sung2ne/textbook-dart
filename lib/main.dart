void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const TodoApp());
}

class TodoApp extends StatelessWidget {
  const TodoApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) {
        final provider = TodoProvider();
        provider.loadSavedToken();
        return provider;
      },
      child: MaterialApp(
        // ...
      ),
    );
  }
}

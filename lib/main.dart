import 'package:material_ui/material_ui.dart';
import 'package:my_notes/views/register_view.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(
      MaterialApp(
        title: 'Flutter Demo',
        theme: ThemeData(
          // colorScheme: .fromSeed(seedColor: Colors.blue),
          useMaterial3: false,
          primarySwatch: Colors.blue,
        ),
        home: const RegisterView(),
      )
  );
}

class Homepage extends StatefulWidget {
  const Homepage({super.key});

  @override
  State<Homepage> createState() => _HomepageState();
}

class _HomepageState extends State<Homepage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Home Page"),),
    );
  }
}

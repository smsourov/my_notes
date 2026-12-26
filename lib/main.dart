import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:material_ui/material_ui.dart';
import 'package:my_notes/firebase_options.dart';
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
      appBar: AppBar(title: Text('Home')),
      body: FutureBuilder(
        // A class to initialize the firebase before anything is shown
        future: Firebase.initializeApp(
          // must initialize the app // A mandatory parameter
          options: DefaultFirebaseOptions
              .currentPlatform, // taken from the generated template
        ),
        builder: (context, snapshot) {
          switch (snapshot.connectionState) {
          // Define behavior according to connection state
            case ConnectionState.done:
              final user = FirebaseAuth.instance.currentUser;
              if (user?.emailVerified ?? false) {
                print('You are a verified user');
              } else {
                print('You need to verify your email first');
              }
              print(FirebaseAuth.instance.currentUser);
              return Text('Done');
            default: // Show loading text until successful connection
              return Text('Loading...');
          }
        },
      ),
    );
  }
}

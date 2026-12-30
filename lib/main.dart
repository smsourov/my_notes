import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:material_ui/material_ui.dart';
import 'package:my_notes/firebase_options.dart';
import 'package:my_notes/views/login_view.dart';
import 'package:my_notes/views/register_view.dart';
import 'package:my_notes/views/verify_email_view.dart';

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
      home: const HomePage(),
      routes: {
        '/login/': (context) => LoginView(),
        '/register/': (context) => RegisterView(),
      },
    ),
  );
}

class HomePage extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return FutureBuilder(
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
            if (user != null) {
              if (user.emailVerified) {
                print('Email is verified');
              } else {
                return VerifyEmailView();
              }
            } else {
              return LoginView();
            }
            return Text('Done');
          default: // Show loading text until successful connection
            return Text('Loading...');
        }
      },
    );
  }
}

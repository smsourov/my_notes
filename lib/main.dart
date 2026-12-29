import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:material_ui/material_ui.dart';
import 'package:my_notes/firebase_options.dart';
import 'package:my_notes/views/login_view.dart';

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
    ),
  );
}

class HomePage extends StatelessWidget {
  const new({super.key});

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
              } else {
                Navigator.of(context).push(
                  MaterialPageRoute(builder: (context) => (VerifyEmailView())),
                );
              }
              return Text('Done');
            default: // Show loading text until successful connection
              return Text('Loading...');
          }
        },
      ),
    );
  }
}

class VerifyEmailView extends StatefulWidget {
  const new({super.key});

  @override
  State<VerifyEmailView> createState() => _VerifyEmailViewState();
}

class _VerifyEmailViewState extends State<VerifyEmailView> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Verify email')),
      body: Column(
        children: [
          Text('Please verify email address'),
          TextButton(
            onPressed: () async {
              // Taken from ChatGPT for debugging
              // It seems Firebase has blocked the windows device
              try {
                final user = FirebaseAuth.instance.currentUser;
                if (user == null) {
                  debugPrint('No authenticated user found.');
                  return;
                }

                debugPrint('Sending verification email to: ${user.email}');

                await user.sendEmailVerification();

                debugPrint('Firebase accepted the verification email request.');
              } on FirebaseAuthException catch (e) {
                debugPrint('Firebase Auth Error: ${e.code}');
                debugPrint('Message: ${e.message}');
              } catch (e) {
                debugPrint('Unexpected error: $e');
              }
            },
            child: Text('Send email verification'),
          ),
        ],
      ),
    );
  }
}

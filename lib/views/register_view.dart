import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:material_ui/material_ui.dart';
import 'package:my_notes/firebase_options.dart';

class RegisterView extends StatefulWidget {
  const RegisterView({super.key});

  @override
  State<RegisterView> createState() => _RegisterViewState();
}

class _RegisterViewState extends State<RegisterView> {
  // TextEditingController is needed to get the input text
  late final TextEditingController
  _email; // Use 'late' to assure the compiler that the variable will be used
  late final TextEditingController
  _password; // once it is assigned with some value in the future

  // Initialize state
  @override
  void initState() {
    _email = TextEditingController();
    _password = TextEditingController();
    super.initState();
  }

  // Dispose state
  @override
  void dispose() {
    _email.dispose();
    _password.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Register')),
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
              return Column(
                // Once the future is successfully built, return the column
                children: [
                  TextField(
                    enableSuggestions: false,
                    autocorrect: false,
                    keyboardType: TextInputType.emailAddress, // The input field is an email address type.
                    controller: _email, // Define which TextEditingController variable to use for the field
                    decoration: InputDecoration(
                      hint: Text(
                        'Enter your email',
                      ), // The hint inside the text field
                    ),
                  ),
                  TextField(
                    obscureText: true, // Password should not be seen
                    obscuringCharacter: '⬛', // Show black boxes instead of dots
                    enableSuggestions: false,
                    autocorrect: false,
                    controller: _password,
                    decoration: InputDecoration(
                      hint: Text('Enter your password'),
                    ),
                  ),
                  TextButton(
                    onPressed: () async {
                      // async is needed as 'await' was used.
                      final email = _email.text;
                      final password = _password.text;
                      try {
                        final userCredential = await FirebaseAuth.instance
                            .createUserWithEmailAndPassword(
                          email: email,
                          password: password,
                        );
                        print(userCredential); // See the credentials
                      } on FirebaseAuthException catch (e) {
                        if (e.code == 'weak-password') {
                          print('Weak password');
                        } else if (e.code == 'email-already-in-use') {
                          print('Email is already in use');
                        } else if (e.code == 'invalid-email') {
                          print('Invalid email');
                        } else {}
                        {
                          print(e.code);
                        }
                      }
                      // createUserWithEmailAndPassword is a future type, await is needed
                    },
                    child: Text('Register now'),
                  ),
                ],
              );
            default: // Show loading text until successful connection
              return Text('Loading...');
          }
        },
      ),
    );
  }
}

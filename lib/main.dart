import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:material_ui/material_ui.dart';
import 'firebase_options.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const RegisterViewState());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(
        // This is the theme of your application.
        //
        // TRY THIS: Try running your application with "flutter run". You'll see
        // the application has a purple toolbar. Then, without quitting the app,
        // try changing the seedColor in the colorScheme below to Colors.green
        // and then invoke "hot reload" (save your changes or press the "hot
        // reload" button in a Flutter-supported IDE, or press "r" if you used
        // the command line to start the app).
        //
        // Notice that the counter didn't reset back to zero; the application
        // state is not lost during the reload. To reset the state, use hot
        // restart instead.
        //
        // This works for code too, not just values: Most code changes can be
        // tested with just a hot reload.
        // colorScheme: .fromSeed(seedColor: Colors.blue),
        primarySwatch: Colors.blue,
        useMaterial3: false,
      ),
      home: const LoginView(title: 'Flutter Demo Home Page'),
    );
  }
}

class RegisterViewState extends StatefulWidget {
  const new({super.key});

  @override
  State<RegisterViewState> createState() => _RegisterViewStateState();
}

class _RegisterViewStateState extends State<RegisterViewState> {
  @override
  Widget build(BuildContext context) {
    return Container();
  }
}

class LoginView extends StatefulWidget {
  const LoginView({super.key, required this.title});

  // This widget is the home page of your application. It is stateful, meaning
  // that it has a State object (defined below) that contains fields that affect
  // how it looks.

  // This class is the configuration for the state. It holds the values (in this
  // case the title) provided by the parent (in this case the App widget) and
  // used by the build method of the State. Fields in a Widget subclass are
  // always marked "final".

  final String title;

  @override
  State<LoginView> createState() => _LoginViewState();
}

class _LoginViewState extends State<LoginView> {
  // TextEditingController is needed to get the input text
  late final TextEditingController _email; // Use 'late' to assure the compiler that the variable will be used
  late final TextEditingController _password; // once it is assigned with some value in the future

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
    // This method is rerun every time setState is called, for instance as done
    // by the _incrementCounter method above.
    //
    // The Flutter framework has been optimized to make rerunning build methods
    // fast, so that you can just rebuild anything that needs updating rather
    // than having to individually change instances of widgets.

    return Scaffold(
      appBar: AppBar(title: Text('Register')),
      body: FutureBuilder( // A class to initialize the firebase before anything is shown
        future: Firebase.initializeApp( // must initialize the app // A mandatory parameter
          options: DefaultFirebaseOptions.currentPlatform, // taken from the generated template
        ),
        builder: (context, snapshot) {
          switch (snapshot.connectionState) { // Define behavior according to connection state
            case ConnectionState.done:
              // TODO: Handle this case.
              return Column( // Once the future is successfully built, return the column
                children: [
                  TextField(
                    enableSuggestions: false,
                    autocorrect: false,
                    keyboardType: TextInputType.emailAddress, // The input field is an email address type.
                    controller: _email, // Define which TextEditingController variable to use for the field
                    decoration: InputDecoration(
                      hint: Text('Enter your email'), // The hint inside the text field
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
                  TextButton(onPressed: () async { // async is needed as 'await' was used.
                    final email = _email.text;
                    final password = _password.text;
                    final userCredential = await FirebaseAuth.instance.createUserWithEmailAndPassword(email: email, password: password); // createUserWithEmailAndPassword is a future type, await is needed
                    print(userCredential); // See the credentials
                  }, child: Text('Register now')),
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

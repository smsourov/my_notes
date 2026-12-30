import 'package:firebase_auth/firebase_auth.dart';
import 'package:material_ui/material_ui.dart';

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


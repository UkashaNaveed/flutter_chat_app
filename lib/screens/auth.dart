import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_chat_app/widgets/image_picker.dart';

import 'dart:io';

import 'package:supabase_flutter/supabase_flutter.dart';

final firebaseAuth = FirebaseAuth.instance;

class Auth extends StatefulWidget {
  const Auth({super.key});

  @override
  State<Auth> createState() => _AuthState();
}

class _AuthState extends State<Auth> {
  var _isLogin = true;
  final _formKey = GlobalKey<FormState>();
  var _enteredEmail = '';
  var _enteredPassword = '';
  var _enteredUserName = '';

  File? _pickedImageFile;
  var _isAuthentication = false;

  void _showSnackBar(String message) {
    ScaffoldMessenger.of(context).clearSnackBars();
    ScaffoldMessenger.of(context)
        .showSnackBar(SnackBar(content: Text(message)));
  }

  void _onSubmit() async {
    final isValid = _formKey.currentState!.validate();

    if (!isValid || !_isLogin && _pickedImageFile == null) {
      _showSnackBar('Please Pick An Image!');

      return;
    }

    _formKey.currentState!.save();

    setState(() {
      _isAuthentication = true;
    });

    try {
      if (_isLogin) {
        // Implement the Login logic
        final credentials = await firebaseAuth.signInWithEmailAndPassword(
          email: _enteredEmail,
          password: _enteredPassword,
        );
        _showSnackBar('Logged In successfully: $credentials');
      } else {
        // Sign up logic (your existing code)
        final credentials = await firebaseAuth.createUserWithEmailAndPassword(
          email: _enteredEmail,
          password: _enteredPassword,
        );

        /* final storageRef = FirebaseStorage.instance
            .ref()
            .child('user_images')
            .child('${credentials.user!.uid}.jpg');

        await storageRef.putFile(_pickedImageFile!);
        final imageUrl = await storageRef.getDownloadURL();
        print(imageUrl);*/

        final supabase = Supabase.instance.client;
        final imageExtension = _pickedImageFile!.path.split('.').last;
        final imagePath = '${credentials.user!.uid}.$imageExtension';
        await supabase.storage
            .from('user_images')
            .upload(imagePath, _pickedImageFile!);
        final imageUrl = supabase.storage
            .from('user_images')
            .getPublicUrl(imagePath);

        await FirebaseFirestore.instance
            .collection('users')
            .doc('${credentials.user!.uid}')
            .set({
              'user-name': _enteredUserName,
              'email': _enteredEmail,
              'imageurl': imageUrl,
            });
        _showSnackBar('Signed up successfully: $credentials  $imageUrl');
      }

      _formKey.currentState!.reset();
    } on FirebaseAuthException catch (error) {
      // Improved error handling
      var message = 'Authentication Failed.';

      if (error.code == 'email-already-in-use') {
        message = 'This email address is already in use.';
      } else if (error.code == 'user-not-found' ||
          error.code == 'wrong-password') {
        message = 'Invalid email or password.';
      } else {
        // Use Firebase's default message if available
        message = error.message ?? message;
      }

      _showSnackBar(message);
    }
    setState(() {
      _isAuthentication = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).colorScheme.primary,

      body: Center(
        child: SingleChildScrollView(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                margin: EdgeInsets.fromLTRB(20, 30, 20, 20),
                width: 200,
                child: Image.asset('assets/images/chat.png'),
              ),

              Card(
                margin: const EdgeInsets.all(20),
                child: SingleChildScrollView(
                  child: Padding(
                    padding: EdgeInsets.all(16),
                    child: Form(
                      key: _formKey,
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          if (!_isLogin)
                            UserImagePicker(
                              PickedImageFile: (v) {
                                _pickedImageFile = v;
                              },
                            ),
                          TextFormField(
                            decoration: InputDecoration(
                              label: Text('Email Address'),
                            ),

                            keyboardType: TextInputType.emailAddress,
                            autocorrect: false,
                            textCapitalization: TextCapitalization.none,
                            validator: (value) {
                              if (value == null ||
                                  value.trim().isEmpty ||
                                  !value.contains('@')) {
                                return ' Please Enter A Valid Email Address!';
                              }

                              return null;
                            },
                            onSaved: (newValue) => _enteredEmail = newValue!,
                          ),
                          if (!_isLogin)
                            TextFormField(
                              decoration: InputDecoration(
                                label: Text('UserName'),
                              ),

                              keyboardType: TextInputType.name,
                              autocorrect: false,
                              enableSuggestions: false,
                              validator: (value) {
                                if (value == null ||
                                    value.isEmpty ||
                                    value.trim().length < 4) {
                                  return ' Please Enter A Valid User Name!';
                                }

                                return null;
                              },
                              onSaved: (newValue) =>
                                  _enteredUserName = newValue!,
                            ),
                          TextFormField(
                            decoration: InputDecoration(
                              label: Text('Password'),
                            ),

                            obscureText: true,
                            validator: (value) {
                              if (value == null || value.trim().length < 6) {
                                return ' Please Enter A Valid Password!';
                              }

                              return null;
                            },
                            onSaved: (newValue) => _enteredPassword = newValue!,
                          ),

                          SizedBox(height: 12),
                          if (_isAuthentication)
                            Center(child: CircularProgressIndicator()),

                          if (!_isAuthentication)
                            ElevatedButton(
                              onPressed: _onSubmit,
                              style: ElevatedButton.styleFrom(
                                backgroundColor: Theme.of(context)
                                    .colorScheme
                                    .primaryContainer,
                              ),
                              child: Text(_isLogin ? 'Login' : 'Sign Up'),
                            ),

                          TextButton(
                            onPressed: () {
                              setState(() {
                                _isLogin = !_isLogin;
                              });
                            },
                            child: Text(
                              _isLogin
                                  ? 'Create an Account!'
                                  : 'Already have an Account! Login Instead!',
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

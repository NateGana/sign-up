import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({Key? key}) : super(key: key);

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        scaffoldBackgroundColor: Colors.white,
      ),
      home: Scaffold(
        appBar: AppBar(
          title:
              const Text('Sign Up Form', style: TextStyle(color: Colors.black)),
          backgroundColor: const Color(0xFFFFD700),
          centerTitle: true,
        ),
        body: const Padding(
          padding: EdgeInsets.all(16.0),
          child: SignUpForm(),
        ),
      ),
    );
  }
}

 // This is Stateful
class SignUpForm extends StatefulWidget {
  const SignUpForm({Key? key}) : super(key: key);

  @override
  _SignUpFormState createState() => _SignUpFormState();
}

class _SignUpFormState extends State<SignUpForm> {
  final _nameController = TextEditingController();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();

  String _selectedCourse = 'BSIT';
  String _selectedGender = 'Male';
  double _age = 20;
  DateTime? _birthdate;
  bool _agreedToTerms = false;

  String? _nameError;
  String? _emailError;
  String? _passwordError;
  String? _termsError;

  Color _buttonColor = const Color(0xFFFFD700);
  String _gestureMessage = "Sign Up";
  Color _textColor = Colors.black;

  bool _validateForm() {
    setState(() {
      _nameError = null;
      _emailError = null;
      _passwordError = null;
      _termsError = null;

      if (_nameController.text.trim().isEmpty) {
        _nameError = 'Full name is required';
      }

      if (_emailController.text.trim().isEmpty) {
        _emailError = 'Email address is required';
      } else if (!_emailController.text.contains('@') ||
          !_emailController.text.contains('.')) {
        _emailError = 'Enter a valid email address';
      }

      if (_passwordController.text.length < 6) {
        _passwordError = 'Password must be at least 6 characters';
      }

      if (!_agreedToTerms) {
        _termsError = 'You must agree to terms and conditions';
      }
    });

    return _nameError == null &&
        _emailError == null &&
        _passwordError == null &&
        _termsError == null;
  }

  Future<void> _pickDate() async {
    DateTime? picked = await showDatePicker(
      context: context,
      initialDate: DateTime(2003),
      firstDate: DateTime(1950),
      lastDate: DateTime.now(),
    );

    if (picked != null) {
      setState(() {
        _birthdate = picked;
      });
    }
  }

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          TextField(
            controller: _nameController,
            decoration: InputDecoration(
              labelText: 'Full Name',
              border: const OutlineInputBorder(),
              errorText: _nameError,
            ),
          ),
          const SizedBox(height: 12),
          TextField(
            controller: _emailController,
            decoration: InputDecoration(
              labelText: 'Email Address',
              border: const OutlineInputBorder(),
              errorText: _emailError,
            ),
          ),
          const SizedBox(height: 12),
          TextField(
            controller: _passwordController,
            obscureText: true,
            decoration: InputDecoration(
              labelText: 'Password',
              border: const OutlineInputBorder(),
              errorText: _passwordError,
            ),
          ),
          const SizedBox(height: 12),
          DropdownButtonFormField<String>(
            value: _selectedCourse,
            decoration: const InputDecoration(
              labelText: 'Course',
              border: OutlineInputBorder(),
            ),
            items: ['BSIT', 'BSCS', 'BSIS'].map((String value) {
              return DropdownMenuItem<String>(
                value: value,
                child: Text(value),
              );
            }).toList(),
            onChanged: (newValue) {
              setState(() {
                _selectedCourse = newValue!;
              });
            },
          ),
          const SizedBox(height: 12),
          const Text('Gender', style: TextStyle(fontWeight: FontWeight.bold)),
          Row(
            children: [
              Radio<String>(
                value: 'Male',
                activeColor: const Color(0xFFFFD700),
                groupValue: _selectedGender,
                onChanged: (value) {
                  setState(() {
                    _selectedGender = value!;
                  });
                },
              ),
              const Text('Male'),
              const SizedBox(width: 20),
              Radio<String>(
                value: 'Female',
                activeColor: const Color(0xFFFFD700),
                groupValue: _selectedGender,
                onChanged: (value) {
                  setState(() {
                    _selectedGender = value!;
                  });
                },
              ),
              const Text('Female'),
            ],
          ),
          const SizedBox(height: 12),
          Text('Age: ${_age.round()}',
              style: const TextStyle(fontWeight: FontWeight.bold)),
          Slider(
            value: _age,
            min: 15,
            max: 60,
            activeColor: const Color(0xFFFFD700),
            onChanged: (value) {
              setState(() {
                _age = value;
              });
            },
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              Text(
                _birthdate == null
                    ? 'Birthdate: Not Selected'
                    : 'Birthdate: ${_birthdate!.year}-${_birthdate!.month}-${_birthdate!.day}',
              ),
              const Spacer(),
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.black,
                  foregroundColor: const Color(0xFFFFD700),
                ),
                onPressed: _pickDate,
                child: const Text('Select Date'),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              Checkbox(
                value: _agreedToTerms,
                activeColor: const Color(0xFFFFD700),
                checkColor: Colors.black,
                onChanged: (value) {
                  setState(() {
                    _agreedToTerms = value!;
                  });
                },
              ),
              const Text('I agree to Terms and Conditions'),
            ],
          ),
          if (_termsError != null)
            Text(
              _termsError!,
              style: const TextStyle(color: Colors.red, fontSize: 12),
            ),
          const SizedBox(height: 20),
          GestureDetector(
            onTap: () {
              setState(() {
                _buttonColor = Colors.green;
                _textColor = Colors.white;
                _gestureMessage = "👆 Single Tap Detected!";
              });
              _validateForm();
            },
            onDoubleTap: () {
              setState(() {
                _buttonColor = Colors.orange;
                _textColor = Colors.white;
                _gestureMessage = "👏 Double Tap Detected!";
              });
              _validateForm();
            },
            onLongPress: () {
              setState(() {
                _buttonColor = Colors.red;
                _textColor = Colors.white;
                _gestureMessage = "✋ Long Press Detected!";
              });
              _validateForm();
            },
            child: Container(
              width: double.infinity,
              height: 50,
              alignment: Alignment.center,
              decoration: BoxDecoration(
                color: _buttonColor,
                borderRadius: BorderRadius.circular(8),
                border: Border.all(color: Colors.black),
              ),
              child: Text(
                _gestureMessage,
                style: TextStyle(
                  color: _textColor,
                  fontWeight: FontWeight.bold,
                  fontSize: 16,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

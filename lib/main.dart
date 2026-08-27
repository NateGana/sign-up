import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({Key? key}) : super(key: key);

//This is the root
  @override
  Widget build(BuildContext context) {
    const Color darkYellow = Color(0xFFFFC107);

    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        scaffoldBackgroundColor: Colors.white,
        primaryColor: darkYellow,
      ),
      home: Scaffold(
        appBar: AppBar(
          title: Row(
            mainAxisSize: MainAxisSize.min,
            children: const [
              Icon(Icons.person_add_alt_1, color: Colors.black),
              SizedBox(width: 8),
              Text(
                'Sign Up Form',
                style:
                    TextStyle(color: Colors.black, fontWeight: FontWeight.bold),
              ),
            ],
          ),
          backgroundColor: darkYellow,
          centerTitle: true,
          elevation: 0,
        ),
        body: const SignUpForm(),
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

  Color _buttonColor = const Color(0xFFFFC107);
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
    const Color darkYellow = Color(0xFFFFC107);

    return LayoutBuilder(
      builder: (context, constraints) {
        return SingleChildScrollView(
          child: ConstrainedBox(
            constraints: BoxConstraints(minHeight: constraints.maxHeight),
            child: Padding(
              padding:
                  const EdgeInsets.symmetric(horizontal: 20.0, vertical: 24.0),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  TextField(
                    controller: _nameController,
                    decoration: InputDecoration(
                      labelText: 'Full Name',
                      prefixIcon: const Icon(Icons.person_outline),
                      border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(6)),
                      errorText: _nameError,
                    ),
                  ),
                  TextField(
                    controller: _emailController,
                    decoration: InputDecoration(
                      labelText: 'Email Address',
                      prefixIcon: const Icon(Icons.email_outlined),
                      border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(6)),
                      errorText: _emailError,
                    ),
                  ),
                  TextField(
                    controller: _passwordController,
                    obscureText: true,
                    decoration: InputDecoration(
                      labelText: 'Password',
                      prefixIcon: const Icon(Icons.lock_outline),
                      border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(6)),
                      errorText: _passwordError,
                    ),
                  ),
                  DropdownButtonFormField<String>(
                    value: _selectedCourse,
                    decoration: InputDecoration(
                      labelText: 'Course',
                      prefixIcon: const Icon(Icons.school_outlined),
                      border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(6)),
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
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text('Gender',
                          style: TextStyle(fontWeight: FontWeight.bold)),
                      Row(
                        children: [
                          Radio<String>(
                            value: 'Male',
                            activeColor: darkYellow,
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
                            activeColor: darkYellow,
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
                    ],
                  ),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('Age: ${_age.round()}',
                          style: const TextStyle(fontWeight: FontWeight.bold)),
                      Slider(
                        value: _age,
                        min: 15,
                        max: 60,
                        activeColor: darkYellow,
                        onChanged: (value) {
                          setState(() {
                            _age = value;
                          });
                        },
                      ),
                    ],
                  ),
                  Row(
                    children: [
                      const Icon(Icons.cake_outlined, color: Colors.black54),
                      const SizedBox(width: 8),
                      Text(
                        _birthdate == null
                            ? 'Birthdate: Not Selected'
                            : 'Birthdate: ${_birthdate!.year}-${_birthdate!.month.toString().padLeft(2, '0')}-${_birthdate!.day.toString().padLeft(2, '0')}',
                      ),
                      const Spacer(),
                      ElevatedButton.icon(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.black,
                          foregroundColor: darkYellow,
                          shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(6)),
                        ),
                        onPressed: _pickDate,
                        icon: const Icon(Icons.calendar_today, size: 16),
                        label: const Text('Select Date'),
                      ),
                    ],
                  ),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Checkbox(
                            value: _agreedToTerms,
                            activeColor: darkYellow,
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
                          style:
                              const TextStyle(color: Colors.red, fontSize: 12),
                        ),
                    ],
                  ),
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
                        borderRadius: BorderRadius.circular(6),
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
            ),
          ),
        );
      },
    );
  }
}

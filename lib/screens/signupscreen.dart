import 'package:clearpasspwc/firebase/signup.dart';
import 'package:flutter/material.dart';
 

class SignUpScreen extends StatefulWidget {
  const SignUpScreen({super.key});

  @override
  _SignUpScreenState createState() => _SignUpScreenState();
}

class _SignUpScreenState extends State<SignUpScreen> {
  final _formKey = GlobalKey<FormState>();

  final List<String> roles = ['Student', 'Administration', 'Program Chair'];

  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  final TextEditingController _confirmPasswordController = TextEditingController();
  final TextEditingController _idController = TextEditingController();
  final TextEditingController _courseController = TextEditingController();
  final TextEditingController _fullNameController = TextEditingController();

  bool _showPassword = false;
  bool _showConfirmPassword = false;
  bool _isSubmitted = false;
  String _selectedRole = 'Student';
  String? _signUpError;

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    _confirmPasswordController.dispose();
    _idController.dispose();
    _courseController.dispose();
    _fullNameController.dispose();
    super.dispose();
  }

  void _handleSignUp() async {
    final isValid = _formKey.currentState?.validate() ?? false;
    setState(() {
      _isSubmitted = true;
      _signUpError = null;
    });

    if (!isValid) {
      setState(() => _isSubmitted = false);
      return;
    }

    if (_passwordController.text.trim() != _confirmPasswordController.text.trim()) {
      setState(() {
        _signUpError = 'Passwords do not match.';
        _isSubmitted = false;
      });
      return;
    }

    final signUpService = FirebaseSignUpService();

    String? error = await signUpService.signUp(
      email: _emailController.text.trim(),
      password: _passwordController.text.trim(),
      fullName: _fullNameController.text.trim(),
      idNumber: _idController.text.trim(),
      role: _selectedRole,
      course: _selectedRole == 'Student' ? _courseController.text.trim() : null,
    );

    if (!mounted) return;

    if (error != null) {
      setState(() {
        _signUpError = error;
        _isSubmitted = false;
      });
      return;
    }

    Navigator.pop(context);
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Account created successfully! Please log in.'),
        backgroundColor: Colors.black,
        duration: Duration(seconds: 2),
        behavior: SnackBarBehavior.floating,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF8B0000),
      body: GestureDetector(
        onTap: () => FocusScope.of(context).unfocus(),
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(30),
            child: Form(
              key: _formKey,
              child: ListView(
                children: [
                  Align(
                    alignment: Alignment.centerLeft,
                    child: GestureDetector(
                      onTap: () => Navigator.pop(context),
                      child: const Padding(
                        padding: EdgeInsets.only(bottom: 20),
                        child: Icon(Icons.arrow_back, color: Colors.white, size: 30),
                      ),
                    ),
                  ),
                  const Center(
                    child: Text(
                      'Create Account',
                      style: TextStyle(fontSize: 30, color: Colors.white, fontWeight: FontWeight.bold),
                    ),
                  ),
                  const SizedBox(height: 15),
                  _buildTextField('Full Name', controller: _fullNameController),
                  _buildTextField('Email', controller: _emailController, isEmail: true),
                  _buildTextField('Password', controller: _passwordController, isPasswordField: true),
                  _buildTextField('Confirm Password', controller: _confirmPasswordController, isPasswordField: true),
                  _buildTextField('ID Number', controller: _idController),
                  if (_selectedRole == 'Student')
                    _buildTextField('Course', controller: _courseController),
                  const SizedBox(height: 15),
                  _buildRoleDropdown(),
                  const SizedBox(height: 25),
                  SizedBox(
                    width: double.infinity,
                    height: 45,
                    child: ElevatedButton(
                      onPressed: _isSubmitted ? null : _handleSignUp,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.white,
                        foregroundColor: Colors.black,
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
                        textStyle: const TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
                      ),
                      child: _isSubmitted
                          ? const CircularProgressIndicator()
                          : const Text('Sign Up'),
                    ),
                  ),
                  if (_signUpError != null)
                    CustomErrorMessage(message: _signUpError!),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildTextField(
    String hint, {
    required TextEditingController controller,
    bool isPasswordField = false,
    bool isEmail = false,
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 15),
      child: TextFormField(
        controller: controller,
        obscureText: isPasswordField
            ? (hint == 'Password' ? !_showPassword : !_showConfirmPassword)
            : false,
        decoration: InputDecoration(
          hintText: hint,
          filled: true,
          fillColor: Colors.white,
          border: OutlineInputBorder(borderRadius: BorderRadius.circular(15), borderSide: BorderSide.none),
          contentPadding: const EdgeInsets.symmetric(vertical: 12, horizontal: 15),
          suffixIcon: isPasswordField
              ? IconButton(
                  icon: Icon(
                    (hint == 'Password' ? _showPassword : _showConfirmPassword)
                        ? Icons.visibility
                        : Icons.visibility_off,
                    color: Colors.black,
                  ),
                  onPressed: () {
                    setState(() {
                      if (hint == 'Password') {
                        _showPassword = !_showPassword;
                      } else {
                        _showConfirmPassword = !_showConfirmPassword;
                      }
                    });
                  },
                )
              : null,
        ),
        validator: (value) {
          if (value == null || value.isEmpty) {
            return 'This field is required';
          }
          if (isEmail &&
              !RegExp(r'^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,4}$').hasMatch(value)) {
            return 'Invalid email';
          }
          return null;
        },
      ),
    );
  }

  Widget _buildRoleDropdown() {
    return Padding(
      padding: const EdgeInsets.only(bottom: 15),
      child: DropdownButtonFormField<String>(
        value: _selectedRole,
        decoration: InputDecoration(
          filled: true,
          fillColor: Colors.white,
          border: OutlineInputBorder(borderRadius: BorderRadius.circular(15)),
          contentPadding: const EdgeInsets.symmetric(vertical: 12, horizontal: 15),
        ),
        items: roles.map((role) => DropdownMenuItem(value: role, child: Text(role))).toList(),
        onChanged: (newValue) {
          setState(() {
            _selectedRole = newValue!;
          });
        },
      ),
    );
  }
}

class CustomErrorMessage extends StatelessWidget {
  final String message;
  const CustomErrorMessage({super.key, required this.message});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 20),
      child: Text(
        message,
        style: const TextStyle(color: Colors.red, fontSize: 16),
        textAlign: TextAlign.center,
      ),
    );
  }
}

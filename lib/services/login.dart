import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:aplicacion/services/auth_correo.dart';
import 'package:aplicacion/screens/home.dart';
import 'package:aplicacion/services/adminroot.dart';

// nota
class RegisterPage extends StatefulWidget {
  const RegisterPage({super.key});

  @override
  State<RegisterPage> createState() => _RegisterPageState();
}

class _RegisterPageState extends State<RegisterPage> {
  final FirebaseAuth _auth = FirebaseAuth.instance;
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  
  
  

  // Controladores
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _usuarioController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();

  // Estado
  bool _isLoading = false;
  bool _verificationEmailSent = false;
  String? _registeredUserId;

  // Validación de email
  bool _isValidEmail(String email) {
    return RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$').hasMatch(email);
  }

  // Paso 1: Registrar usuario y enviar email de verificación
  Future<void> _registerAndSendVerificationEmail() async {
    String email = _emailController.text.trim();
    String usuario = _usuarioController.text.trim();
    String password = _passwordController.text;

    if (!_isValidEmail(email)) {
      _showSnackBar('Ingresa un correo electrónico válido');
      return;
    }
    if (usuario.isEmpty) {
      _showSnackBar('El usuario es requerido');
      return;
    }
    if (password.length < 6) {
      _showSnackBar('La contraseña debe tener al menos 6 caracteres');
      return;
    }

    setState(() => _isLoading = true);

    try {
      //<==================================================ahi se va a Crear usuario en Firebase Auth
      //solo guarda correo y contraseña
      //no guarda usuario
      UserCredential userCredential =
          await _auth.createUserWithEmailAndPassword(
        email: email,
        password: password,
      );

      User? user = userCredential.user;
      if (user != null) {
        // Enviar email de verificación
        await user.sendEmailVerification();

        setState(() {
          _verificationEmailSent = true;
          _registeredUserId = user.uid;
        });

        _showSnackBar('Correo de verificación enviado a $email');
      }
    } on FirebaseAuthException catch (e) {
      String message;
      switch (e.code) {
        case 'weak-password':
          message = 'La contraseña es demasiado débil';
          break;
        case 'email-already-in-use':
          message = 'Este correo ya está registrado';
          break;
        case 'invalid-email':
          message = 'Correo inválido';
          break;
        default:
          message = 'Error: ${e.message}';
      }
      _showSnackBar(message);
    } catch (e) {
      _showSnackBar('Error inesperado: $e');
    } finally {
      setState(() => _isLoading = false);
    }
  }

  // Paso 2: Verificar si el email fue confirmado y guardar en Firestore
  Future<void> _checkEmailVerificationAndComplete() async {
    if (_registeredUserId == null) return;

    setState(() => _isLoading = true);

    try {
      User? user = _auth.currentUser;
      await user?.reload();
      user = _auth.currentUser;

      if (user != null && user.emailVerified) {
    
        await _firestore.collection('usuarios').doc(user.uid).set({
          'email': user.email,
          'usuario': _usuarioController.text.trim(),
          'fecha_registro': FieldValue.serverTimestamp(),
          'verificado': true,
        });

        _showSnackBar('¡Registro completado con éxito!');
        
        // Limpiar formulario
        _emailController.clear();
        _usuarioController.clear();
        _passwordController.clear();
        setState(() {
          _verificationEmailSent = false;
          _registeredUserId = null;
        });

        // Opcional: Navegar a login o home
        if (mounted) {
          Navigator.of(context).pop(); // o push a otra pantalla
        }
      } else {
        _showSnackBar('Aún no has verificado tu correo. Revisa tu bandeja.');
      }
    } catch (e) {
      _showSnackBar('Error al verificar: $e');
    } finally {
      setState(() => _isLoading = false);
    }
  }

  void _showSnackBar(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(message)),
    );
  }

  @override
  void dispose() {
    _emailController.dispose();
    _usuarioController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Colors.white, Colors.white],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
         

         
        ),
        padding: const EdgeInsets.symmetric(horizontal: 42),
        child: Center(
          child: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Image.asset('assets/logo.jpg', width: 300, height: 140),
                const SizedBox(height: 2),

                const Text(
                  'Crear cuenta',
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 4),
                //iniciar con google


                ElevatedButton(
  onPressed: () async {
    try {
      // 1. Llama a tu servicio de Google Sign-In
      final userCredential = await GoogleSignInService.signInWithGoogle();
      if (userCredential?.user != null) {
        
        Navigator.of(context).pushReplacement(
          MaterialPageRoute(
            builder: (context) => const Home(), 
          ),
        );
      }
    } catch (e) {
      print("Error al iniciar sesión con Google: $e");
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Error al iniciar sesión. Intenta de nuevo.')),
      );
    }
  },
  child: const Text('Iniciar Sesión con Google'),
),




                // Email
                TextField(
                  controller: _emailController,
                  keyboardType: TextInputType.emailAddress,
                  enabled: !_verificationEmailSent,
                  decoration: const InputDecoration(
                    labelText: 'Correo electrónico',
                    border: OutlineInputBorder(),
                  ),
                ),
                const SizedBox(height: 16),

                // Usuario
                TextField(
                  controller: _usuarioController,
                  enabled: !_verificationEmailSent,
                  decoration: const InputDecoration(
                    labelText: 'Usuario',
                    border: OutlineInputBorder(),
                  ),
                ),
                const SizedBox(height: 16),

                // Contraseña
                TextField(
                  controller: _passwordController,
                  obscureText: true,
                  enabled: !_verificationEmailSent,
                  decoration: const InputDecoration(
                    labelText: 'Contraseña (mín. 6)',
                    border: OutlineInputBorder(),
                  ),
                ),
                const SizedBox(height: 144),

                // Botón según estado
                if (_verificationEmailSent) ...[
                  const Text(
                    'Revisa tu correo y haz clic en el enlace para verificar.',
                    textAlign: TextAlign.center,
                    style: TextStyle(fontSize: 14, color: Colors.black54),
                  ),
                  const SizedBox(height: 6),
                  ElevatedButton(
                    onPressed: _isLoading ? null : _checkEmailVerificationAndComplete,
                    child: _isLoading
                        ? const CircularProgressIndicator(color: Colors.white)
                        : const Text('Ya verifiqué mi correo'),
                  ),
                  const SizedBox(height: 8),
                  TextButton(
                    onPressed: _isLoading ? null : _registerAndSendVerificationEmail,
                    child: const Text('Reenviar correo de verificación'),
                  ),
                ] else
                 Padding(
  padding: const EdgeInsets.all(16.0),
  child: Row(
    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
    children: [
      Expanded(
        child: ElevatedButton(
          onPressed: _isLoading
              ? null
              : () {
                  final email = _emailController.text.trim();
                  final usuario = _usuarioController.text.trim();
                  final password = _passwordController.text;

                  if (email == AppConfig.email &&
                      usuario == AppConfig.usuario &&
                      password == AppConfig.password) {
                    Navigator.of(context).pushReplacement(
                    //  MaterialPageRoute(builder: (context) => Home()),
                      MaterialPageRoute(builder: (context) => ListaPerfiles(perfiles: perfilesEjemplo)),
                    );
                  } else {
                    _showSnackBar("Credenciales incorrectas");
                  }
                },
          child: const Text("Iniciar sesión"), // añadido
        ),
      ),
      const SizedBox(width: 16), // Espacio entre botones
      Expanded(
        child: ElevatedButton(
          onPressed: _isLoading
              ? null
              : () {
                  final email = _emailController.text.trim();
                  final usuario = _usuarioController.text.trim();
                  final password = _passwordController.text;

                  if (email == AppConfig.email &&
                      usuario == AppConfig.usuario &&
                      password == AppConfig.password) {
                    Navigator.of(context).pushReplacement(
                     MaterialPageRoute(builder: (context) => Home()),
                      //MaterialPageRoute(builder: (context) => ListaPerfiles(perfiles: perfilesEjemplo)),
                    );
                  } else {
                    _showSnackBar("Credenciales incorrectas");
                  }
                },
          child: _isLoading
              ? const CircularProgressIndicator(color: Colors.white)
              : const Text('Registrarse'),
        ),
      ),
    ],
  ),
),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
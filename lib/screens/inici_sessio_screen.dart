import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../models/usuari.dart';
import '../services/auth_service.dart';
import '../services/usuari_service.dart';
import '../styles/app_styles.dart';
import '../widgets/selector_mode.dart';
import '../widgets/contingut_centrat.dart';
import '../l10n/l10n.dart';
import '../models/idioma.dart';

// A01 · Inici de sessió / Crear compte
class IniciSessioScreen extends StatefulWidget {
  const IniciSessioScreen({super.key});

  @override
  State<IniciSessioScreen> createState() => _IniciSessioScreenState();
}

class _IniciSessioScreenState extends State<IniciSessioScreen> {
  final _formKey = GlobalKey<FormState>();
  final _correuCtrl = TextEditingController();
  final _contrasenyaCtrl = TextEditingController();
  final _nomCtrl = TextEditingController();
  final _repeticioCtrl = TextEditingController();
  bool _amagarContrasenya = true;
  bool _carregant = false;
  late final AuthService _auth;
  late final UsuariService _usuaris;

  @override
  void initState() {
    super.initState();
    // Serveis que dona el Provider de main.dart
    _auth = context.read<AuthService>();
    _usuaris = context.read<UsuariService>();
  }

  bool _modeCrear = false; // false = Iniciar sessió · true = Crear compte

  @override
  void dispose() {
    _correuCtrl.dispose();
    _contrasenyaCtrl.dispose();
    _nomCtrl.dispose();
    _repeticioCtrl.dispose();
    super.dispose();
  }

  Future<void> _entrar() async {
    if (!_formKey.currentState!.validate()) return;

    setState(() => _carregant = true);
    try {
      await _auth.iniciarSessio(
        correu: _correuCtrl.text.trim(),
        contrasenya: _contrasenyaCtrl.text,
      );
      // Si va bé, no cal fer res: la porta de main.dart ens porta a l'A02
    } on FirebaseAuthException catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(AuthService.missatgeError(context.l, e))),
      );
    } finally {
      if (mounted) setState(() => _carregant = false);
    }
  }

  Future<void> _crearCompte() async {
    if (!_formKey.currentState!.validate()) return;

    final missatger = ScaffoldMessenger.of(context);
    final l = context.l;
    setState(() => _carregant = true);
    try {
      // B01 · Crear el compte a Authentication
      final usuari = await _auth.crearCompte(
        correu: _correuCtrl.text.trim(),
        contrasenya: _contrasenyaCtrl.text,
      );
      // B05 · Desar el perfil a Firestore
      if (usuari != null) {
        await _usuaris.crearPerfil(
          Usuari(
            uid: usuari.uid,
            nom: _nomCtrl.text.trim(),
            correu: _correuCtrl.text.trim(),
            dataAlta: DateTime.now(),
          ),
        );
      }
    } on FirebaseAuthException catch (e) {
      missatger.showSnackBar(
        SnackBar(content: Text(AuthService.missatgeError(l, e))),
      );
    } on FirebaseException catch (e) {
      debugPrint('Error Firestore: ${e.code}');
      missatger.showSnackBar(SnackBar(content: Text(l.errorDesarPerfil)));
    } finally {
      if (mounted) setState(() => _carregant = false);
    }
  }

  Future<void> _recuperarContrasenya() async {
    final correu = _correuCtrl.text.trim();
    final missatger = ScaffoldMessenger.of(context);
    final l = context.l;

    if (correu.isEmpty || !correu.contains('@')) {
      missatger.showSnackBar(SnackBar(content: Text(l.recuperarEscriuCorreu)));
      return;
    }

    try {
      await _auth.recuperarContrasenya(correu);
      missatger.showSnackBar(SnackBar(content: Text(l.recuperarEnviat)));
    } on FirebaseAuthException catch (e) {
      missatger.showSnackBar(
        SnackBar(content: Text(AuthService.missatgeError(l, e))),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final l = context.l;
    return Scaffold(
      body: ContingutCentrat(
        child: SafeArea(
          child: Center(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(AppStyles.spaceL),
              child: Form(
                key: _formKey,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Image.asset('assets/images/logo.png', height: 88),
                    const SizedBox(height: AppStyles.spaceM),
                    Text(
                      l.nomApp,
                      textAlign: TextAlign.center,
                      style: Theme.of(context).textTheme.headlineMedium,
                    ),
                    const SizedBox(height: AppStyles.spaceXS),
                    Text(
                      l.lema,
                      textAlign: TextAlign.center,
                      style: const TextStyle(color: AppStyles.ink),
                    ),
                    const SizedBox(height: AppStyles.spaceXL),
                    SelectorMode(
                      modeCrear: _modeCrear,
                      onChanged: (valor) => setState(() => _modeCrear = valor),
                    ),
                    const SizedBox(height: AppStyles.spaceL),
                    if (_modeCrear) ...[
                      Text(
                        l.campNom,
                        style: const TextStyle(fontWeight: FontWeight.w700),
                      ),
                      const SizedBox(height: AppStyles.spaceS),
                      TextFormField(
                        controller: _nomCtrl,
                        textCapitalization: TextCapitalization.words,
                        decoration: InputDecoration(
                          hintText: l.pistaNom,
                          prefixIcon: const Icon(Icons.person_outline),
                        ),
                        validator: (valor) {
                          if (valor == null || valor.trim().isEmpty) {
                            return l.errorNomBuit;
                          }
                          return null;
                        },
                      ),
                      const SizedBox(height: AppStyles.spaceM),
                    ],
                    Text(
                      l.campCorreu,
                      style: const TextStyle(fontWeight: FontWeight.w700),
                    ),
                    const SizedBox(height: AppStyles.spaceS),
                    TextFormField(
                      controller: _correuCtrl,
                      keyboardType: TextInputType.emailAddress,
                      decoration: InputDecoration(
                        hintText: l.pistaCorreu,
                        prefixIcon: const Icon(Icons.mail_outline),
                      ),
                      validator: (valor) {
                        final correu = valor?.trim() ?? '';
                        if (correu.isEmpty) return l.errorCorreuBuit;
                        if (!correu.contains('@')) {
                          return l.errorCorreuNoValid;
                        }
                        return null;
                      },
                    ),
                    const SizedBox(height: AppStyles.spaceM),
                    Text(
                      l.campContrasenya,
                      style: const TextStyle(fontWeight: FontWeight.w700),
                    ),
                    const SizedBox(height: AppStyles.spaceS),
                    TextFormField(
                      controller: _contrasenyaCtrl,
                      obscureText: _amagarContrasenya,
                      decoration: InputDecoration(
                        hintText: l.pistaContrasenya,
                        prefixIcon: const Icon(Icons.key_outlined),
                        suffixIcon: IconButton(
                          icon: Icon(
                            _amagarContrasenya
                                ? Icons.visibility_outlined
                                : Icons.visibility_off_outlined,
                          ),
                          tooltip: _amagarContrasenya
                              ? l.mostrarContrasenya
                              : l.amagarContrasenya,
                          onPressed: () {
                            setState(() {
                              _amagarContrasenya = !_amagarContrasenya;
                            });
                          },
                        ),
                      ),
                      validator: (valor) {
                        if (valor == null || valor.isEmpty) {
                          return l.pistaContrasenya;
                        }
                        if (_modeCrear && valor.length < 6) {
                          return l.errorContrasenyaCurta;
                        }
                        return null;
                      },
                    ),
                    if (_modeCrear) ...[
                      const SizedBox(height: AppStyles.spaceM),
                      Text(
                        l.campRepetirContrasenya,
                        style: const TextStyle(fontWeight: FontWeight.w700),
                      ),
                      const SizedBox(height: AppStyles.spaceS),
                      TextFormField(
                        controller: _repeticioCtrl,
                        obscureText: _amagarContrasenya,
                        decoration: InputDecoration(
                          hintText: l.pistaRepetirContrasenya,
                          prefixIcon: const Icon(Icons.key_outlined),
                        ),
                        validator: (valor) {
                          if (valor != _contrasenyaCtrl.text) {
                            return l.errorContrasenyesDiferents;
                          }
                          return null;
                        },
                      ),
                    ],
                    const SizedBox(height: AppStyles.spaceL),
                    FilledButton(
                      onPressed: _carregant
                          ? null
                          : (_modeCrear ? _crearCompte : _entrar),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text(_modeCrear ? l.crearCompte : l.entrar),
                          SizedBox(width: AppStyles.spaceS),
                          Icon(Icons.arrow_forward),
                        ],
                      ),
                    ),
                    const SizedBox(height: AppStyles.spaceM),
                    if (!_modeCrear)
                      TextButton(
                        onPressed: _recuperarContrasenya,
                        child: Text(l.oblidatContrasenya),
                      ),
                    const SizedBox(height: AppStyles.spaceS),
                    Text(
                      l.protegimDades,
                      textAlign: TextAlign.center,
                      style: const TextStyle(
                        fontSize: 12,
                        color: AppStyles.ink,
                      ),
                    ),
                    const SizedBox(height: AppStyles.spaceS),
                    Center(
                      child: TextButton.icon(
                        onPressed: () => context.read<Idioma>().alternar(),
                        icon: const Icon(Icons.language, size: 18),
                        label: Text(l.altreIdioma),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

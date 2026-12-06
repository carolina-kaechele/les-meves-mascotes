import 'dart:io';

import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:image_picker/image_picker.dart';
import 'package:path_provider/path_provider.dart';
import 'package:provider/provider.dart';

import '../models/mascota.dart';
import '../services/auth_service.dart';
import '../services/mascota_service.dart';
import '../styles/app_styles.dart';
import '../widgets/camp_targeta.dart';
import '../widgets/foto_mascota.dart';
import '../widgets/contingut_centrat.dart';
import '../l10n/l10n.dart';

// A03 · Nova mascota
class NovaMascotaScreen extends StatefulWidget {
  const NovaMascotaScreen({super.key, this.mascota, this.numMascotes = 0});

  final Mascota? mascota; // null = nova · amb dades = editar
  final int numMascotes; // quantes n'hi ha ja: tria el color de la nova

  @override
  State<NovaMascotaScreen> createState() => _NovaMascotaScreenState();
}

class _NovaMascotaScreenState extends State<NovaMascotaScreen> {
  // Color de la mascota: si s'edita, el que ja tenia; si és nova, va rotant
  // blau → rosa → coral segons quantes mascotes hi ha.
  int get _color =>
      widget.mascota?.color ??
      AppStyles.petColors[widget.numMascotes % AppStyles.petColors.length]
          .toARGB32();

  final _formKey = GlobalKey<FormState>();
  final _nomController = TextEditingController();
  final _racaController = TextEditingController();
  final _pesController = TextEditingController();
  final _xipController = TextEditingController();
  Especie _especie = Especie.gos;
  Sexe? _sexe;
  DateTime? _dataNaixement;
  bool _esterilitzat = false;
  DateTime? _dataEsterilitzacio;
  String? _rutaFoto;
  bool _desant = false;

  @override
  void initState() {
    super.initState();
    final m = widget.mascota;
    if (m != null) {
      _nomController.text = m.nom;
      _racaController.text = m.raca ?? '';
      // Mostrem el pes amb coma, igual que l'escriu l'usuari
      _pesController.text = m.pes?.toString().replaceAll('.', ',') ?? '';
      _xipController.text = m.numXip ?? '';
      _especie = m.especie;
      _sexe = m.sexe;
      _dataNaixement = m.dataNaixement;
      _esterilitzat = m.esterilitzat;
      _dataEsterilitzacio = m.dataEsterilitzacio;
      _rutaFoto = m.rutaFoto;
    }
  }

  @override
  void dispose() {
    _nomController.dispose();
    _racaController.dispose();
    _pesController.dispose();
    _xipController.dispose();
    super.dispose();
  }

  Future<void> _triarDataNaixement() async {
    final data = await showDatePicker(
      context: context,
      initialDate: _dataNaixement ?? DateTime.now(),
      firstDate: DateTime(2000),
      lastDate: DateTime.now(),
      helpText: context.l.campDataNaixement,
    );
    if (!mounted) return;
    if (data != null) setState(() => _dataNaixement = data);
  }

  Future<void> _triarDataEsterilitzacio() async {
    final data = await showDatePicker(
      context: context,
      initialDate: _dataEsterilitzacio ?? DateTime.now(),
      firstDate: _dataNaixement ?? DateTime(2000),
      lastDate: DateTime.now(),
      helpText: context.l.campDataEsterilitzacio,
    );
    if (!mounted) return;
    if (data != null) setState(() => _dataEsterilitzacio = data);
  }

  String _data(DateTime? d) => d == null
      ? context.l.tocaPerTriar
      : '${d.day.toString().padLeft(2, '0')}/'
            '${d.month.toString().padLeft(2, '0')}/${d.year}';

  // Tria una foto de la galeria i, al mòbil, la copia a la carpeta de l'app
  Future<void> _triarFoto() async {
    final imatge = await ImagePicker().pickImage(
      source: ImageSource.gallery,
      maxWidth: 1024, // més petita: ocupa menys al mòbil
      imageQuality: 85,
    );
    if (imatge == null) return; // ha cancel·lat

    var ruta = imatge.path; // a Chrome és una adreça temporal (blob:)
    if (!kIsWeb) {
      final carpeta = await getApplicationDocumentsDirectory();
      final nom = 'mascota_${DateTime.now().millisecondsSinceEpoch}.jpg';
      final copia = await File(imatge.path).copy('${carpeta.path}/$nom');
      ruta = copia.path;
    }
    if (!mounted) return;
    setState(() => _rutaFoto = ruta);
  }

  Future<void> _desar() async {
    if (!_formKey.currentState!.validate()) return;
    setState(() => _desant = true);

    final uid = context.read<AuthService>().usuariActual!.uid;
    final mascotes = context.read<MascotaService>();
    final original = widget.mascota; // null si és nova
    final mascota = Mascota(
      id: original?.id ?? '', // nova: l'id el posa Firestore
      nom: _nomController.text.trim(),
      especie: _especie,
      raca: _racaController.text.trim().isEmpty
          ? null
          : _racaController.text.trim(),
      sexe: _sexe,
      dataNaixement: _dataNaixement,
      pes: double.tryParse(_pesController.text.trim().replaceAll(',', '.')),
      numXip: _xipController.text.trim().isEmpty
          ? null
          : _xipController.text.trim(),
      esterilitzat: _esterilitzat,
      dataEsterilitzacio: _esterilitzat ? _dataEsterilitzacio : null,
      rutaFoto: _rutaFoto,
      color: _color,
    );

    try {
      if (original == null) {
        await mascotes.crearMascota(uid, mascota);
      } else {
        await mascotes.actualitzarMascota(uid, mascota);
      }
      if (!mounted) return;
      Navigator.pop(context);
    } catch (e) {
      if (!mounted) return;
      setState(() => _desant = false);
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text(context.l.errorDesarMascota)));
    }
  }

  @override
  Widget build(BuildContext context) {
    final l = context.l;
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.mascota == null ? l.novaMascota : l.editarMascota),
      ),
      body: ContingutCentrat(
        child: SafeArea(
          child: Form(
            key: _formKey,
            child: ListView(
              padding: const EdgeInsets.all(AppStyles.spaceM),
              children: [
                // Foto: tocar-la per triar-ne una de la galeria
                Center(
                  child: Column(
                    children: [
                      GestureDetector(
                        onTap: _triarFoto,
                        child: FotoMascota(
                          rutaFoto: _rutaFoto,
                          color: Color(_color),
                          amplada: 120,
                          alcada: 120,
                          midaIcona: 48,
                        ),
                      ),
                      TextButton.icon(
                        onPressed: _triarFoto,
                        icon: const Icon(Icons.photo_library_outlined),
                        label: Text(
                          _rutaFoto == null ? l.afegirFoto : l.canviarFoto,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: AppStyles.spaceM),
                CampTargeta(
                  icona: Icons.badge_outlined,
                  titol: l.campNom,
                  nota: l.obligatori,
                  child: TextFormField(
                    controller: _nomController,
                    textCapitalization: TextCapitalization.words,
                    decoration: InputDecoration(hintText: l.pistaNomMascota),
                    validator: (valor) =>
                        (valor == null || valor.trim().isEmpty)
                        ? l.errorNomMascota
                        : null,
                  ),
                ),
                CampTargeta(
                  icona: Icons.pets,
                  titol: l.campEspecie,
                  nota: l.obligatori,
                  child: SegmentedButton<Especie>(
                    segments: [
                      ButtonSegment(
                        value: Especie.gos,
                        label: Text(l.especieGos),
                      ),
                      ButtonSegment(
                        value: Especie.gat,
                        label: Text(l.especieGat),
                      ),
                      ButtonSegment(
                        value: Especie.altres,
                        label: Text(l.especieAltres),
                      ),
                    ],
                    selected: {_especie},
                    onSelectionChanged: (seleccio) =>
                        setState(() => _especie = seleccio.first),
                  ),
                ),
                CampTargeta(
                  icona: Icons.category_outlined,
                  titol: l.campRaca,
                  child: TextFormField(
                    controller: _racaController,
                    textCapitalization: TextCapitalization.words,
                    decoration: InputDecoration(hintText: l.pistaRaca),
                  ),
                ),
                CampTargeta(
                  icona: Icons.wc,
                  titol: l.campSexe,
                  child: SegmentedButton<Sexe>(
                    segments: [
                      ButtonSegment(
                        value: Sexe.femella,
                        icon: const Icon(Icons.female),
                        label: Text(l.sexeFemella),
                      ),
                      ButtonSegment(
                        value: Sexe.mascle,
                        icon: const Icon(Icons.male),
                        label: Text(l.sexeMascle),
                      ),
                    ],
                    selected: _sexe == null ? <Sexe>{} : {_sexe!},
                    emptySelectionAllowed: true,
                    onSelectionChanged: (seleccio) => setState(
                      () => _sexe = seleccio.isEmpty ? null : seleccio.first,
                    ),
                  ),
                ),
                CampTargeta(
                  icona: Icons.cake_outlined,
                  titol: l.campDataNaixement,
                  child: InkWell(
                    onTap: _triarDataNaixement,
                    child: InputDecorator(
                      decoration: const InputDecoration(
                        suffixIcon: Icon(Icons.calendar_today),
                      ),
                      child: Text(
                        _dataNaixement == null
                            ? l.formatData
                            : _data(_dataNaixement),
                      ),
                    ),
                  ),
                ),
                CampTargeta(
                  icona: Icons.monitor_weight_outlined,
                  titol: l.campPesKg,
                  child: TextFormField(
                    controller: _pesController,
                    keyboardType: const TextInputType.numberWithOptions(
                      decimal: true,
                    ),
                    decoration: InputDecoration(hintText: l.pistaPes),
                    validator: (valor) {
                      final text = valor?.trim() ?? '';
                      if (text.isEmpty) return null; // és opcional
                      final pes = double.tryParse(text.replaceAll(',', '.'));
                      if (pes == null || pes <= 0 || pes > 150) {
                        return l.errorPes;
                      }
                      return null;
                    },
                  ),
                ),
                CampTargeta(
                  icona: Icons.memory,
                  titol: l.campNumXip,
                  child: TextFormField(
                    controller: _xipController,
                    keyboardType: TextInputType.number,
                    inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                    maxLength: 15,
                    decoration: InputDecoration(hintText: l.pistaXip),
                    validator: (valor) {
                      final text = valor?.trim() ?? '';
                      if (text.isEmpty) return null; // és opcional
                      if (text.length != 15) {
                        return l.errorXip;
                      }
                      return null;
                    },
                  ),
                ),
                CampTargeta(
                  icona: Icons.health_and_safety_outlined,
                  titol: textEsterilitzat(l, _sexe),
                  trailing: Switch(
                    value: _esterilitzat,
                    onChanged: (valor) => setState(() {
                      _esterilitzat = valor;
                      if (!valor) _dataEsterilitzacio = null;
                    }),
                  ),
                  child: _esterilitzat
                      ? InkWell(
                          onTap: _triarDataEsterilitzacio,
                          child: InputDecorator(
                            decoration: InputDecoration(
                              labelText: l.campDataEsterilitzacio,
                              suffixIcon: const Icon(Icons.calendar_today),
                            ),
                            child: Text(_data(_dataEsterilitzacio)),
                          ),
                        )
                      : Text(
                          l.preguntaEsterilitzacio,
                          style: const TextStyle(fontSize: 13),
                        ),
                ),
                const SizedBox(height: AppStyles.spaceS),
                FilledButton.icon(
                  onPressed: _desant ? null : _desar,
                  icon: const Icon(Icons.check),
                  label: Text(_desant ? l.desant : l.desar),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../models/registre.dart';
import '../services/auth_service.dart';
import '../services/registre_service.dart';
import '../styles/app_styles.dart';
import '../widgets/camp_targeta.dart';
import '../widgets/contingut_centrat.dart';
import '../l10n/l10n.dart';

// A06 · Nou registre
class NouRegistreScreen extends StatefulWidget {
  const NouRegistreScreen({super.key, required this.mascotaId, this.registre});

  final String mascotaId;
  final Registre? registre; // null = nou
  @override
  State<NouRegistreScreen> createState() => _NouRegistreScreenState();
}

class _NouRegistreScreenState extends State<NouRegistreScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nomController = TextEditingController();
  final _clinicaController = TextEditingController();
  final _notesController = TextEditingController();
  TipusRegistre _tipus = TipusRegistre.vacuna;
  DateTime _dataAplicada = DateUtils.dateOnly(DateTime.now());
  DateTime? _properaDosi;
  bool _desant = false;

  @override
  void initState() {
    super.initState();
    final r = widget.registre;
    if (r != null) {
      _tipus = r.tipus;
      _nomController.text = r.nom;
      _dataAplicada = r.dataAplicada;
      _properaDosi = r.properaDosi;
      _clinicaController.text = r.clinica ?? '';
      _notesController.text = r.notes ?? '';
    }
  }

  @override
  void dispose() {
    _nomController.dispose();
    _clinicaController.dispose();
    _notesController.dispose();
    super.dispose();
  }

  String _data(DateTime? d) => d == null
      ? context.l.tocaPerTriar
      : '${d.day.toString().padLeft(2, '0')}/'
            '${d.month.toString().padLeft(2, '0')}/${d.year}';

  String? _textOpcional(TextEditingController c) =>
      c.text.trim().isEmpty ? null : c.text.trim();

  Future<void> _triarDataAplicada() async {
    final data = await showDatePicker(
      context: context,
      initialDate: _dataAplicada,
      firstDate: DateTime(2000),
      lastDate: DateTime.now(),
      helpText: context.l.campDataAplicacio,
    );
    if (!mounted) return;
    if (data != null) setState(() => _dataAplicada = data);
  }

  Future<void> _triarProperaDosi() async {
    final data = await showDatePicker(
      context: context,
      initialDate: _properaDosi ?? _dataAplicada.add(const Duration(days: 365)),
      firstDate: _dataAplicada,
      lastDate: DateTime.now().add(const Duration(days: 365 * 5)),
      helpText: context.l.properaDosi,
    );
    if (!mounted) return;
    if (data != null) setState(() => _properaDosi = data);
  }

  Future<void> _desar() async {
    if (!_formKey.currentState!.validate()) return;
    setState(() => _desant = true);

    final uid = context.read<AuthService>().usuariActual!.uid;
    final registres = context.read<RegistreService>();
    final original = widget.registre;
    final registre = Registre(
      id: original?.id ?? '', // nou: l'id el posa Firestore
      mascotaId: widget.mascotaId,
      tipus: _tipus,
      nom: _nomController.text.trim(),
      dataAplicada: _dataAplicada,
      properaDosi: _properaDosi,
      clinica: _textOpcional(_clinicaController),
      avisar: original?.avisar ?? false,
      notes: _textOpcional(_notesController),
    );

    try {
      if (original == null) {
        await registres.crearRegistre(uid, registre);
      } else {
        await registres.actualitzarRegistre(uid, registre);
      }
      if (!mounted) return;
      Navigator.pop(context);
    } catch (e) {
      if (!mounted) return;
      setState(() => _desant = false);
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text(context.l.errorDesarRegistre)));
    }
  }

  Future<void> _esborrar() async {
    // Els serveis es llegeixen abans de cap await
    final uid = context.read<AuthService>().usuariActual!.uid;
    final registres = context.read<RegistreService>();
    final l = context.l;
    final confirmat = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(l.esborrarRegistreTitol),
        content: Text(l.esborrarRegistrePregunta(widget.registre!.nom)),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: Text(l.cancellar),
          ),
          TextButton(
            onPressed: () => Navigator.pop(context, true),
            style: TextButton.styleFrom(foregroundColor: AppStyles.error),
            child: Text(l.esborrar),
          ),
        ],
      ),
    );
    if (confirmat != true) return;

    try {
      await registres.esborrarRegistre(uid, widget.registre!);
      if (!mounted) return;
      Navigator.pop(context); // torna a l'historial
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text(l.errorEsborrarRegistre)));
    }
  }

  @override
  Widget build(BuildContext context) {
    final l = context.l;
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.registre == null ? l.nouRegistre : l.editarRegistre),
        actions: [
          if (widget.registre != null)
            IconButton(
              icon: const Icon(Icons.delete_outline),
              tooltip: l.esborrarRegistre,
              onPressed: _esborrar,
            ),
        ],
      ),
      body: ContingutCentrat(
        child: SafeArea(
          child: Form(
            key: _formKey,
            child: ListView(
              padding: const EdgeInsets.all(AppStyles.spaceM),
              children: [
                CampTargeta(
                  icona: Icons.category_outlined,
                  titol: l.campTipus,
                  nota: l.obligatori,
                  child: SegmentedButton<TipusRegistre>(
                    segments: [
                      ButtonSegment(
                        value: TipusRegistre.vacuna,
                        label: Text(l.tipusVacuna),
                      ),
                      ButtonSegment(
                        value: TipusRegistre.desparasitacioInterna,
                        label: Text(l.tipusDespInternaCurt),
                      ),
                      ButtonSegment(
                        value: TipusRegistre.desparasitacioExterna,
                        label: Text(l.tipusDespExternaCurt),
                      ),
                    ],
                    showSelectedIcon: false,
                    selected: {_tipus},
                    onSelectionChanged: (seleccio) =>
                        setState(() => _tipus = seleccio.first),
                  ),
                ),
                CampTargeta(
                  icona: Icons.vaccines_outlined,
                  titol: l.campNomProducte,
                  nota: l.obligatori,
                  child: TextFormField(
                    controller: _nomController,
                    textCapitalization: TextCapitalization.sentences,
                    decoration: InputDecoration(hintText: l.pistaNomProducte),
                    validator: (valor) =>
                        (valor == null || valor.trim().isEmpty)
                        ? l.errorNomProducte
                        : null,
                  ),
                ),
                CampTargeta(
                  icona: Icons.calendar_today_outlined,
                  titol: l.campDataAplicacio,
                  nota: l.obligatori,
                  child: InkWell(
                    onTap: _triarDataAplicada,
                    child: InputDecorator(
                      decoration: const InputDecoration(
                        suffixIcon: Icon(Icons.calendar_today),
                      ),
                      child: Text(_data(_dataAplicada)),
                    ),
                  ),
                ),
                CampTargeta(
                  icona: Icons.event_repeat,
                  titol: l.campProperaDosi,
                  nota: l.recomanat,
                  child: InkWell(
                    onTap: _triarProperaDosi,
                    child: InputDecorator(
                      decoration: const InputDecoration(
                        suffixIcon: Icon(Icons.event),
                      ),
                      child: Text(
                        _properaDosi == null
                            ? l.formatData
                            : _data(_properaDosi),
                      ),
                    ),
                  ),
                ),
                CampTargeta(
                  icona: Icons.local_hospital_outlined,
                  titol: l.campClinica,
                  nota: l.opcional,
                  child: TextFormField(
                    controller: _clinicaController,
                    textCapitalization: TextCapitalization.words,
                    decoration: InputDecoration(hintText: l.pistaClinica),
                  ),
                ),
                CampTargeta(
                  icona: Icons.notes,
                  titol: l.campNotes,
                  nota: l.opcional,
                  child: TextFormField(
                    controller: _notesController,
                    textCapitalization: TextCapitalization.sentences,
                    maxLines: 3,
                    decoration: InputDecoration(hintText: l.pistaNotes),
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

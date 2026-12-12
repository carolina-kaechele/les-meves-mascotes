// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Spanish Castilian (`es`).
class AppLocalizationsEs extends AppLocalizations {
  AppLocalizationsEs([String locale = 'es']) : super(locale);

  @override
  String get nomApp => 'Mis mascotas';

  @override
  String get errorDesarPerfil =>
      'La cuenta se ha creado, pero no se ha podido guardar el perfil.';

  @override
  String get recuperarEscriuCorreu =>
      'Escribe tu correo arriba y vuelve a tocar el enlace.';

  @override
  String get recuperarEnviat =>
      'Si hay una cuenta con este correo, te hemos enviado un enlace.';

  @override
  String get lema => 'La cartilla de salud digital para tus mascotas';

  @override
  String get carregant => 'Cargando';

  @override
  String get campNom => 'Nombre';

  @override
  String get pistaNom => '¿Cómo te llamas?';

  @override
  String get errorNomBuit => 'Escribe tu nombre';

  @override
  String get campCorreu => 'Correo electrónico';

  @override
  String get pistaCorreu => 'hola@ejemplo.es';

  @override
  String get errorCorreuBuit => 'Escribe tu correo';

  @override
  String get errorCorreuNoValid => 'El correo no es válido';

  @override
  String get campContrasenya => 'Contraseña';

  @override
  String get pistaContrasenya => 'Escribe la contraseña';

  @override
  String get mostrarContrasenya => 'Mostrar la contraseña';

  @override
  String get amagarContrasenya => 'Ocultar la contraseña';

  @override
  String get errorContrasenyaCurta => 'Mínimo 6 caracteres';

  @override
  String get campRepetirContrasenya => 'Repite la contraseña';

  @override
  String get pistaRepetirContrasenya => 'Vuelve a escribirla';

  @override
  String get errorContrasenyesDiferents => 'Las contraseñas no coinciden';

  @override
  String get crearCompte => 'Crear cuenta';

  @override
  String get entrar => 'Entrar';

  @override
  String get oblidatContrasenya => '¿Has olvidado la contraseña?';

  @override
  String get protegimDades => 'Protegemos los datos clínicos de tus mascotas';

  @override
  String get iniciarSessio => 'Iniciar sesión';

  @override
  String get authCorreuNoValid => 'El correo no es válido.';

  @override
  String get authCredencials => 'El correo o la contraseña no son correctos.';

  @override
  String get authCorreuEnUs => 'Ya hay una cuenta con este correo.';

  @override
  String get authContrasenyaFeble =>
      'La contraseña debe tener al menos 6 caracteres.';

  @override
  String get authMassaIntents =>
      'Demasiados intentos. Vuelve a probar dentro de un rato.';

  @override
  String get authSenseConnexio => 'No hay conexión a internet.';

  @override
  String get authErrorGeneric => 'Ha habido un error. Vuelve a probarlo.';

  @override
  String get esterilitzatMascle => 'Esterilizado';

  @override
  String get esterilitzatFemella => 'Esterilizada';

  @override
  String get esterilitzatSenseSexe => 'Esterilizado/a';

  @override
  String get especieGos => 'Perro';

  @override
  String get especieGat => 'Gato';

  @override
  String get especieAltres => 'Otros';

  @override
  String get edatMenysDunMes => 'Menos de un mes';

  @override
  String edatMesos(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n meses',
      one: '1 mes',
    );
    return '$_temp0';
  }

  @override
  String edatAnys(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n años',
      one: '1 año',
    );
    return '$_temp0';
  }

  @override
  String edatAnysIMesos(String anys, String mesos) {
    return '$anys y $mesos';
  }

  @override
  String nascutMascle(String data) {
    return 'Nacido el $data';
  }

  @override
  String nascutFemella(String data) {
    return 'Nacida el $data';
  }

  @override
  String nascutSenseSexe(String data) {
    return 'Nacido/a el $data';
  }

  @override
  String get esborrarMascotaTitol => 'Borrar mascota';

  @override
  String esborrarMascotaPregunta(String nom) {
    return '¿Seguro que quieres borrar a $nom? No se puede deshacer.';
  }

  @override
  String get cancellar => 'Cancelar';

  @override
  String get esborrar => 'Borrar';

  @override
  String get errorEsborrarMascota => 'No se ha podido borrar la mascota';

  @override
  String get errorCarregarFitxa => 'No se ha podido cargar la ficha';

  @override
  String get editar => 'Editar';

  @override
  String get historial => 'Historial';

  @override
  String get nouRegistre => 'Nuevo registro';

  @override
  String get campSexe => 'Sexo';

  @override
  String get sexeMascle => 'Macho';

  @override
  String get sexeFemella => 'Hembra';

  @override
  String get campPes => 'Peso';

  @override
  String get campXip => 'Chip';

  @override
  String get campDataEsterilitzacio => 'Fecha de esterilización';

  @override
  String get tipusVacuna => 'Vacuna';

  @override
  String get tipusDespInterna => 'Desparasitación interna';

  @override
  String get tipusDespExterna => 'Desparasitación externa';

  @override
  String get estatAlDia => 'Al día';

  @override
  String get estatTocaAviat => 'Toca pronto';

  @override
  String get estatVencut => 'Vencido';

  @override
  String properaDosiData(String data) {
    return 'Próxima dosis: $data';
  }

  @override
  String historialDe(String nom) {
    return 'Historial · $nom';
  }

  @override
  String get vacunes => 'Vacunas';

  @override
  String get desparasitacions => 'Desparasitaciones';

  @override
  String get afegirRegistre => 'Añadir registro';

  @override
  String get errorCarregarHistorial => 'No se ha podido cargar el historial';

  @override
  String get senseVacunes => 'Todavía no hay vacunas';

  @override
  String get senseDesparasitacions => 'Todavía no hay desparasitaciones';

  @override
  String get tancarSessio => 'Cerrar sesión';

  @override
  String get benvingut => 'BIENVENIDO/A';

  @override
  String get benvingutDeNou => 'BIENVENIDO/A DE NUEVO';

  @override
  String get hola => '¡Hola!';

  @override
  String holaNom(String nom) {
    return 'Hola, $nom';
  }

  @override
  String get errorCarregarMascotes => 'No se han podido cargar las mascotas';

  @override
  String get senseMascotesTitol => 'Todavía no tienes ninguna mascota';

  @override
  String get senseMascotesText =>
      'Añade la primera y empieza a llevar su cartilla de salud';

  @override
  String get afegeixPrimeraMascota => 'Añade la primera mascota';

  @override
  String get afegirMascota => 'Añadir mascota';

  @override
  String get estatTotAlDia => 'Todo al día';

  @override
  String get tocaPerTriar => 'Toca para elegir';

  @override
  String get campDataAplicacio => 'Fecha de aplicación';

  @override
  String get properaDosi => 'Próxima dosis';

  @override
  String get errorDesarRegistre => 'No se ha podido guardar el registro';

  @override
  String get esborrarRegistreTitol => '¿Borrar registro?';

  @override
  String esborrarRegistrePregunta(String nom) {
    return '¿Seguro que quieres borrar «$nom»? No se puede deshacer.';
  }

  @override
  String get errorEsborrarRegistre => 'No se ha podido borrar el registro';

  @override
  String get editarRegistre => 'Editar registro';

  @override
  String get esborrarRegistre => 'Borrar registro';

  @override
  String get campTipus => 'Tipo';

  @override
  String get obligatori => 'Obligatorio';

  @override
  String get tipusDespInternaCurt => 'Desp. interna';

  @override
  String get tipusDespExternaCurt => 'Desp. externa';

  @override
  String get campNomProducte => 'Nombre del producto o tratamiento';

  @override
  String get pistaNomProducte => 'ej.: Polivalente, NexGard, Milbemax…';

  @override
  String get errorNomProducte => 'Escribe el nombre de la vacuna o el producto';

  @override
  String get campProperaDosi => 'Próxima dosis prevista';

  @override
  String get recomanat => 'Recomendado';

  @override
  String get formatData => 'DD/MM/AAAA';

  @override
  String get campClinica => 'Veterinario o centro';

  @override
  String get opcional => 'Opcional';

  @override
  String get pistaClinica => 'ej.: Clínica veterinaria de Flix';

  @override
  String get campNotes => 'Notas y observaciones';

  @override
  String get pistaNotes => 'ej.: Reacciones leves, lote de la vacuna…';

  @override
  String get desant => 'Guardando…';

  @override
  String get desar => 'Guardar';

  @override
  String get campDataNaixement => 'Fecha de nacimiento';

  @override
  String get errorDesarMascota => 'No se ha podido guardar la mascota';

  @override
  String get novaMascota => 'Nueva mascota';

  @override
  String get editarMascota => 'Editar mascota';

  @override
  String get afegirFoto => 'Añadir foto';

  @override
  String get canviarFoto => 'Cambiar foto';

  @override
  String get pistaNomMascota => 'ej.: Luna, Thor, Niebla…';

  @override
  String get errorNomMascota => 'Escribe el nombre de la mascota';

  @override
  String get campEspecie => 'Especie';

  @override
  String get campRaca => 'Raza';

  @override
  String get pistaRaca => 'ej.: Golden Retriever, Común europeo…';

  @override
  String get campPesKg => 'Peso (kg)';

  @override
  String get pistaPes => 'ej.: 4,5';

  @override
  String get errorPes => 'Escribe un peso válido en kg';

  @override
  String get campNumXip => 'Número de chip';

  @override
  String get pistaXip => '15 cifras';

  @override
  String get errorXip => 'El chip debe tener 15 cifras';

  @override
  String get preguntaEsterilitzacio =>
      '¿Ha sido intervenido/a quirúrgicamente?';

  @override
  String get canviarIdioma => 'Cambiar a catalán';

  @override
  String get altreIdioma => 'Català';

  @override
  String get altreIdiomaCurt => 'CA';
}

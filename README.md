# 🐾 Les meves mascotes

**La cartilla de salut digital per a les teves mascotes.**

App mòbil feta amb **Flutter** i **Firebase** per portar al mòbil les dades de cada mascota i el seu historial de vacunes i desparasitacions. D'un cop d'ull indica què està **al dia**, què **toca aviat** i què ha **vençut**.

Projecte final del curs **FSE552026 · Desenvolupament d'aplicacions mòbils per a iOS i Android amb Flutter** (CIFO La Violeta, 2026).
Autora: **Carolina Kaechele** · Docent: Eduard Carreras.

---

## 📱 Captures

| Inici de sessió | Inici | Fitxa | Historial |
|---|---|---|---|
| ![Inici de sessió](docs/captures/a01_inici_sessio.png) | ![Inici](docs/captures/a02_inici.png) | ![Fitxa](docs/captures/a04_fitxa.png) | ![Historial](docs/captures/a05_historial_desparasitacions.png) |

| Crear compte | Sense mascotes | Editar mascota | Nou registre |
|---|---|---|---|
| ![Crear compte](docs/captures/a01_crear_compte.png) | ![Estat buit](docs/captures/a02_inici_buit.png) | ![Editar mascota](docs/captures/a03_editar_mascota.png) | ![Nou registre](docs/captures/a06_nou_registre.png) |

Els dissenys originals, fets amb Google Stitch, són a [`docs/disseny/`](docs/disseny/).

---

## ✨ Funcionalitats

- **Compte d'usuari:** crear compte, iniciar sessió, recuperar la contrasenya per correu i tancar sessió.
- **Mascotes:** afegir, veure, editar i esborrar. Nom, espècie, raça, sexe, data de naixement (amb l'edat calculada), pes, número de xip, esterilització i foto.
- **Registres sanitaris:** vacunes i desparasitacions (internes i externes), amb data d'aplicació, propera dosi, clínica i notes. Es poden editar i esborrar.
- **Historial** per mascota, amb pestanyes Vacunes i Desparasitacions.
- **Estat de cada registre** segons la propera dosi: 🟢 *Al dia* · 🟠 *Toca aviat* (30 dies o menys) · 🔴 *Vençut*. A l'Inici, cada mascota mostra el seu pitjor estat i quin registre és (per exemple «Vençut: Milbemax»).
- **Dos idiomes:** català i castellà, amb botó per canviar-lo (també el calendari).
- **Color automàtic** per a cada mascota nova i **disseny adaptable** a pantalles grans.

---

## 🛠️ Tecnologies

| Àmbit | Eina |
|---|---|
| App | Flutter · Dart 3 · Material 3 |
| Backend | Firebase Authentication · Cloud Firestore (pla gratuït Spark) |
| Estat | `provider` (serveis compartits i `ChangeNotifier` per a l'idioma) |
| Idiomes | `flutter_localizations` · `intl` · fitxers `.arb` |
| Fotos | `image_picker` · `path_provider` (la foto es desa al mòbil) |
| Icona | `flutter_launcher_icons` |
| Tipografia | Fredoka i Nunito |
| Disseny | Google Stitch |

---

## 🗂️ Estructura

```
lib/
  main.dart     MultiProvider, tema, idiomes i porta de sessió
  l10n/         app_ca.arb, app_es.arb i l10n.dart
  models/       usuari, mascota, registre, idioma
  services/     auth, usuari, mascota i registre (accés a Firebase)
  screens/      una pantalla per fitxer (A01–A06)
  widgets/      mascota_card, estat_mascota, etiqueta, foto_mascota,
                camp_targeta, selector_mode, contingut_centrat
  styles/       app_styles.dart (colors, espais, tipografia)
```

**Dades a Firestore:**

```
usuaris/{uid}                      → nom, correu, dataAlta
  └─ mascotes/{mascotaId}          → dades de la mascota
       └─ registres/{registreId}   → vacunes i desparasitacions
```

Les regles de seguretat ([`firestore.rules`](firestore.rules)) fan que cada usuari només pugui llegir i escriure les seves pròpies dades.

---

## ▶️ Com provar-la

### Amb l'APK (Android)

1. Copia el fitxer `app-debug.apk` al mòbil.
2. Obre'l i permet instal·lar apps d'origen desconegut si el mòbil ho demana.
3. Entra amb el compte de prova (les credencials són a la memòria del projecte) o crea'n un de nou.

### Des del codi

Cal tenir [Flutter](https://docs.flutter.dev/get-started/install) instal·lat.

```bash
git clone https://github.com/carolina-kaechele/les-meves-mascotes.git
cd les-meves-mascotes
flutter pub get
flutter run -d chrome        # o amb un mòbil Android connectat: flutter run
```

Per generar l'APK:

```bash
flutter build apk --debug
```

El fitxer queda a `build/app/outputs/flutter-apk/app-debug.apk`.

> A la versió web la foto de la mascota només es manté mentre l'app és oberta; a l'APK es desa al mòbil.

---

## 🔭 Millores futures

- Notificacions abans de la propera dosi i llista d'avisos.
- Triar el color de cada mascota i galeria de fotos i vídeos.
- Seguiment del pes i exportar la cartilla en PDF per al veterinari.
- Verificar el correu en crear el compte i opció d'esborrar el compte.
- Publicar-la a Google Play.

---

📄 Més detalls a la memòria del projecte (lliurada a CIFO Virtual).

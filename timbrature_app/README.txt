Progetto Flutter - Timbrature App (base)
----------------------------------------
Contenuto:
 - lib/: codice Dart (modelli, schermi, provider)
 - android/.../mipmap-*/ic_launcher.png : icona app (trasparente sfondo)

Istruzioni rapide:
1) Copia questa cartella in una workspace e apri in Android Studio o VS Code.
2) Esegui `flutter pub get`.
3) Se usi la geolocalizzazione, aggiungi i permessi nel file AndroidManifest.xml.
4) Per aggiornare l'icona ufficiale nei vari density folders, sostituisci i file in android/app/src/main/res/mipmap-*/ con versioni scalate.

Note:
 - Se l'app era installata, disinstalla prima per ricreare il DB con le nuove colonne.

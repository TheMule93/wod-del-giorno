# WOD del Giorno — prototipo APK Android

App indipendente (non ufficiale, non affiliata a CrossFit, LLC) che mostra il Workout of the Day
pubblicato sulla pagina ufficiale https://www.crossfit.com/workout, con interfaccia in italiano,
opzioni Rx / Intermedio / Principiante, carichi convertiti in kg e una routine forza/tecnica
collegata ai movimenti del WOD, calcolata dai PR inseriti dall'utente.

## Funzionalità
- Scarica il WOD del giorno (e gli ultimi 14 giorni) dalla fonte ufficiale all'apertura o con "Aggiorna".
- Cache locale: offline mostra l'ultimo WOD scaricato.
- PR modificabili, salvati solo sul dispositivo (localStorage nella WebView). Nessun account, nessun database centrale.
- Punteggio e note per giorno, salvati solo sul dispositivo.
- Routine forza/tecnica generata dai movimenti presenti nel WOD, con percentuali e kg dai PR.

## Limiti noti del prototipo
- Traduzione: interfaccia, etichette e frasi più comuni della prescrizione sono in italiano;
  stimolo/strategia restano in inglese come pubblicati dalla fonte.
- Se CrossFit cambia la struttura della pagina, il parsing potrebbe richiedere un aggiornamento.
- APK firmato con chiave debug: va bene per prove e condivisione manuale, non per il Play Store.

## Installazione manuale (Android 7.0 / API 24 o superiore)
1. Copia `wod-del-giorno.apk` sul telefono (chat, email, USB…).
2. Tocca il file e, se richiesto, consenti l'installazione da questa origine
   (Impostazioni > Sicurezza > Installa app sconosciute, per l'app da cui apri il file).
3. Conferma l'installazione e apri "WOD del Giorno". Serve internet al primo avvio.

## Ricompilare dai sorgenti
Servono JDK 17 e Android SDK (platform 34, build-tools 34.0.0) in `../tools`
come descritto in `build.sh`, poi: `./build.sh`
Package: `it.mulo.woddelgiorno` · versionName `1.0-prototipo` · minSdk 24 · targetSdk 34.

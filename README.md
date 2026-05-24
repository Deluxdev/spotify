# Spotify Acadêmico

App Flutter acadêmico inspirado em interfaces de streaming musical.

## Tecnologias obrigatórias usadas

- TabBar + BottomNavigationBar
- SharedPreferences
- HTTP (`package:http`)
- MobX (`mobx` + `flutter_mobx`)
- JSON local para modo offline
- Sem SQFlite

## Por que HTTP?

Foi escolhido `http` porque é mais simples, direto e suficiente para consumir JSON remoto em um projeto acadêmico. A arquitetura já permite trocar o mock local por um endpoint real no `MusicRepository`.

## Como rodar

```bash
flutter pub get
flutter run
```

Não é necessário rodar `build_runner`, pois as stores usam MobX sem geração de código, por meio de `Observable`, `Computed` e `Action`.

# Eternal Legends — APK

App Android do **Eternal Legends** (Wartune Ultra): uma WebView em tela cheia
que carrega o jogo em https://eternal-legends-production.up.railway.app/

- Nome do app: **Eternal Legends**
- Pacote: `com.astelee.eternallegends`
- O jogo roda no servidor (Railway); o APK só abre ele no celular, sem navegador.
- Login é o do próprio jogo (criar conta / entrar com a conta existente).

## Baixar o APK

Na aba **Releases** deste repositório: baixe o `Eternal-Legends-N.apk` no
celular e instale (permita "instalar de fontes desconhecidas" para o Chrome
quando o Android pedir).

## Compilar

O build roda no GitHub Actions (workflow `build_apk.yml`) a cada push na
`main` ou manualmente. O APK gerado é publicado como artifact e como release.

Build local (precisa de JDK 17 + Gradle 8.5):

```sh
gradle assembleDebug
# APK em app/build/outputs/apk/debug/app-debug.apk
```

## Assinatura

O APK é assinado com a chave **debug** do Gradle (uso pessoal). Para uma
assinatura de release estável (atualizações sem reinstalar), gere um keystore
JKS e configure a assinatura no workflow.

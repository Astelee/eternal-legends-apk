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

### Build local (manual, sem Gradle)

O Gradle daemon não funciona nesta VM (memória baixa), então o build é feito
direto com as ferramentas do Android SDK:

```sh
./build.sh
# APK em build/Eternal-Legends-1.apk (e copiado para ./Eternal-Legends-1.apk)
```

Requer JDK 17 e Android SDK (platform 34 + build-tools 34). Veja `build.sh`.

### GitHub Actions (pendente)

O workflow `.github/workflows/build_apk.yml` compila o APK no GitHub Actions
(Gradle 8.5 + Java 17) e publica como artifact e release. **Ainda não foi
enviado ao GitHub**: o token do `gh` não tem o escopo `workflow`, então o push
do arquivo de workflow é rejeitado. Para ativar, é preciso autorizar o escopo
(`gh auth refresh -s workflow`) e enviar o arquivo (backup em
`~/workspace/wartune-ultra/build_apk.yml.bak`).

## Assinatura

O APK é assinado com a chave **debug** do Gradle (uso pessoal). Para uma
assinatura de release estável (atualizações sem reinstalar), gere um keystore
JKS e configure a assinatura no workflow.

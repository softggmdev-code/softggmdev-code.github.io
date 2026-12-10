# app-ads.txt

Arquivo publicado na raiz: `https://softggmdev-code.github.io/app-ads.txt`

```
google.com, pub-7025397353923448, DIRECT, f08c47fec0942fa0
```

- `pub-7025397353923448` é o publisher da conta AdMob da Studio GGM (o mesmo dos IDs de app do Maná e do 9 Meses).
  `f08c47fec0942fa0` é o identificador fixo do Google na Trustworthy Accountability Group.
- **Um arquivo serve todos os apps** da mesma conta AdMob: o AdMob lê o app-ads.txt no domínio do
  "site do desenvolvedor" informado na ficha de cada app na Google Play. Por isso o arquivo fica centralizado aqui
  e os apps **não** precisam de endereços próprios, desde que a ficha de cada app aponte para
  `https://softggmdev-code.github.io/`.
- Sites de projeto (`https://softggmdev-code.github.io/<repo>/`) não servem: o AdMob só procura na raiz do host.
- `softggmdev-code.github.io` é um subdomínio de `github.io` (sufixo público); o AdMob aceita até um nível de
  subdomínio do site do desenvolvedor. Confirmar no painel do AdMob (Apps › app-ads.txt) depois da publicação;
  a verificação pode levar até 24 h.
- Se outra rede de anúncios for adicionada, inclua a linha dela aqui.

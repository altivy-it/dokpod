# Changelog

## [0.13.0](https://github.com/altivy-it/dokpod/compare/v0.12.4...v0.13.0) (2026-12-12)


### ⚠ BREAKING CHANGES

* **deploy:** a stack local altivy-keycloak-lab deixa de existir; os scripts de Keycloak usam https://localhost:7443 como BaseUrl padrão.

### Corrigido

* **api:** impeça que a reconexão do agente cancele a leitura de comandos da outra sessão ([#186](https://github.com/altivy-it/dokpod/issues/186)) ([50050c3](https://github.com/altivy-it/dokpod/commit/50050c32403e82df0222f026c7e55b28813d6f1f))
* **deploy:** remova a stack Keycloak legada e use só a plataforma altivy-identity ([#195](https://github.com/altivy-it/dokpod/issues/195)) ([ca3ab45](https://github.com/altivy-it/dokpod/commit/ca3ab459d84a3d6dbc35d3d41a3b95cfca623a83))

## [0.12.4](https://github.com/altivy-it/dokpod/compare/v0.12.3...v0.12.4) (2026-11-27)


### Corrigido

* **api:** corrija o aviso de nova versão com agentes reais (spec 025 T028) ([#182](https://github.com/altivy-it/dokpod/issues/182)) ([2824eec](https://github.com/altivy-it/dokpod/commit/2824eeccbdc719ea623880951bb820108f951f2a))

## [0.12.3](https://github.com/altivy-it/dokpod/compare/v0.12.2...v0.12.3) (2026-11-25)


### Corrigido

* **deps:** force versões corrigidas das dependências transitivas do portal ([#180](https://github.com/altivy-it/dokpod/issues/180)) ([f8d9f88](https://github.com/altivy-it/dokpod/commit/f8d9f88bcc74abe9bba689649956a3cf48d45eac))

## [0.12.2](https://github.com/altivy-it/dokpod/compare/v0.12.1...v0.12.2) (2026-11-25)


### Corrigido

* **api:** recuse a edição de estágio sem host legível (spec 026 T039–T044) ([#178](https://github.com/altivy-it/dokpod/issues/178)) ([1a44d15](https://github.com/altivy-it/dokpod/commit/1a44d158371f089adb2a7f3fa897df5eeac0888e))
* **tooling:** reaproveite a policy UMA existente no provisionamento de autorização ([#177](https://github.com/altivy-it/dokpod/issues/177)) ([aeaf415](https://github.com/altivy-it/dokpod/commit/aeaf41542533f51752c9e5c167809fbc11b3b669))

## [0.12.1](https://github.com/altivy-it/dokpod/compare/v0.12.0...v0.12.1) (2026-11-24)


### Corrigido

* **deploy:** falhe o deploy quando SERVICES não corresponder ao manifesto ([#174](https://github.com/altivy-it/dokpod/issues/174)) ([0e5fbd7](https://github.com/altivy-it/dokpod/commit/0e5fbd7b4236056fb88dce2aec655d1caa3d3ab1))

## [0.12.0](https://github.com/altivy-it/dokpod/compare/v0.11.0...v0.12.0) (2026-11-23)


### Adicionado

* **api:** aceite a exceção de emergência fora da janela de mudança (spec 026 US3) ([#169](https://github.com/altivy-it/dokpod/issues/169)) ([fd0005f](https://github.com/altivy-it/dokpod/commit/fd0005ff4b9a561cd50bd9047812b4b864399de6))
* **api:** configure as janelas de mudança por estágio em Configurações (spec 026 US1) ([#167](https://github.com/altivy-it/dokpod/issues/167)) ([cfa1dec](https://github.com/altivy-it/dokpod/commit/cfa1dec2caefa198b5ee3d8a00cc998c1ac57029))
* **api:** exija a liberação da janela de mudança para enfileirar comandos (spec 026) ([#165](https://github.com/altivy-it/dokpod/issues/165)) ([8ff1dda](https://github.com/altivy-it/dokpod/commit/8ff1ddaf6f9c177d84dea0287c7613d3270e50d4))
* **api:** recuse fora da janela de mudança as ações que mudam o host (spec 026 US2) ([#168](https://github.com/altivy-it/dokpod/issues/168)) ([ae4feb4](https://github.com/altivy-it/dokpod/commit/ae4feb48226a7aab47e276703a57c685f19a55c3))


### Corrigido

* **deps:** atualize o Angular para 22.3.0 junto com as ferramentas ([#173](https://github.com/altivy-it/dokpod/issues/173)) ([b5b1b51](https://github.com/altivy-it/dokpod/commit/b5b1b5123cbad8b9731d53615fa58d9a0f134082))


### Desempenho

* **api:** conclua a spec 026 com medição, documentação e revisão de segurança (spec 026 T035–T037) ([#172](https://github.com/altivy-it/dokpod/issues/172)) ([7ecd797](https://github.com/altivy-it/dokpod/commit/7ecd797fe3f16b371668a2f57638a3e37ca48669))

## [0.11.0](https://github.com/altivy-it/dokpod/compare/v0.10.0...v0.11.0) (2026-11-21)


### Adicionado

* **deploy:** mostre o logo do Dokpod no instalador e aceite --no-logo (spec 036) ([#163](https://github.com/altivy-it/dokpod/issues/163)) ([8ab5562](https://github.com/altivy-it/dokpod/commit/8ab5562b8548de2c419900b887111be816d1d3fd))

## [0.10.0](https://github.com/altivy-it/dokpod/compare/v0.9.1...v0.10.0) (2026-11-20)

A 0.9.2 não teve release final; a correção dela entra nesta versão.

### Adicionado

* **agent:** espace a reconexão da sessão com backoff exponencial e jitter (spec 035) ([#158](https://github.com/altivy-it/dokpod/issues/158)) ([d9096d9](https://github.com/altivy-it/dokpod/commit/d9096d9c65c05057c6cf5cfc136a5cb6563a2aed))

### Corrigido

* **deploy:** grave as respostas do modo guiado e aplique as permissões do installDir (spec 033) ([#156](https://github.com/altivy-it/dokpod/issues/156)) ([d15d8d3](https://github.com/altivy-it/dokpod/commit/d15d8d323eb2cc9d0b257395fe0c3201779b2cc7))

## [0.9.2](https://github.com/altivy-it/dokpod/compare/v0.9.1...v0.9.2) (2026-11-20)


### Corrigido

* **deploy:** grave as respostas do modo guiado e aplique as permissões do installDir (spec 033) ([#156](https://github.com/altivy-it/dokpod/issues/156)) ([d15d8d3](https://github.com/altivy-it/dokpod/commit/d15d8d323eb2cc9d0b257395fe0c3201779b2cc7))

## [0.9.1](https://github.com/altivy-it/dokpod/compare/v0.9.0...v0.9.1) (2026-11-20)


### Corrigido

* **deploy:** corrija a imagem publicada do instalador e o modo guiado (spec 033) ([#154](https://github.com/altivy-it/dokpod/issues/154)) ([0bb69c9](https://github.com/altivy-it/dokpod/commit/0bb69c9a954ed2c4b8d93ab4b2770a92edf6230a))

## [0.9.0](https://github.com/altivy-it/dokpod/compare/v0.8.0...v0.9.0) (2026-11-18)


### ⚠ BREAKING CHANGES

* **deploy:** publique as imagens da edição CE com o prefixo dokpod-ce- (spec 033) ([#150](https://github.com/altivy-it/dokpod/issues/150))

### Adicionado

* **docs:** adiciona portal de documentação versionada com Docusaurus (spec 034) ([#148](https://github.com/altivy-it/dokpod/issues/148)) ([66d21db](https://github.com/altivy-it/dokpod/commit/66d21db31dfcbda8832ea34c774eacac59eda695))
* **docs:** alinhe o rodapé do portal à Altivy ([#153](https://github.com/altivy-it/dokpod/issues/153)) ([1a86630](https://github.com/altivy-it/dokpod/commit/1a86630e4da0f3050b8a2915c9f1718905a385e0))


### Corrigido

* **docs:** alinha menus e favicon do portal com a landing Altivy ([#152](https://github.com/altivy-it/dokpod/issues/152)) ([6af5c1b](https://github.com/altivy-it/dokpod/commit/6af5c1b22ba0d6e1375398f1aac083b4feae39ac))


### Build

* **deploy:** publique as imagens da edição CE com o prefixo dokpod-ce- (spec 033) ([#150](https://github.com/altivy-it/dokpod/issues/150)) ([8dffcab](https://github.com/altivy-it/dokpod/commit/8dffcabd71c3ac24b6084ef509adf7e231ddd1bd))

## [0.8.0](https://github.com/altivy-it/dokpod/compare/v0.7.0...v0.8.0) (2026-11-17)


### Adicionado

* **deploy:** instalador guiado do Dokpod (spec 033) ([#142](https://github.com/altivy-it/dokpod/issues/142)) ([d3a4888](https://github.com/altivy-it/dokpod/commit/d3a48881bb21983fe13ab8bef6b8a01ce0021d85))


### Corrigido

* **deps:** bump @microsoft/signalr from 10.0.11 to 11.0.0 in /frontend/web in the npm-production group across 1 directory ([#146](https://github.com/altivy-it/dokpod/issues/146)) ([6180135](https://github.com/altivy-it/dokpod/commit/6180135903110a53c23ace24bba89fab103d0d38))
* **deps:** bump tslib from 2.8.1 to 2.9.1 in /frontend/web in the npm-production group across 1 directory ([#138](https://github.com/altivy-it/dokpod/issues/138)) ([01fe5b0](https://github.com/altivy-it/dokpod/commit/01fe5b0c526742edb420541cdd9a0b4e9fa2e74e))
* **test:** entregue a senha administrativa ao psql por passfile e falhe sem prompt (spec 033) ([#147](https://github.com/altivy-it/dokpod/issues/147)) ([d6ba4cf](https://github.com/altivy-it/dokpod/commit/d6ba4cf10e4bea6131e892ce5e1be6bf8edbc8f8))

## [0.7.0](https://github.com/altivy-it/dokpod/compare/v0.6.0...v0.7.0) (2026-11-08)


### Adicionado

* **api:** feche o refinamento do aviso de nova versão de imagem (spec 025) ([#136](https://github.com/altivy-it/dokpod/issues/136)) ([1cfb1f3](https://github.com/altivy-it/dokpod/commit/1cfb1f34d53c6e451f4b5a92fdb4cd784c994b30))

## [0.6.0](https://github.com/altivy-it/dokpod/compare/v0.5.1...v0.6.0) (2026-11-07)


### Adicionado

* **api:** alerte sobre imagem desatualizada há mais de N dias (spec 025 US3) ([#134](https://github.com/altivy-it/dokpod/issues/134)) ([a159813](https://github.com/altivy-it/dokpod/commit/a159813a615462d963a453fc74a5d8d8416779e3))
* **api:** baixe a nova versão a partir do aviso de imagem (spec 025 US2) ([#133](https://github.com/altivy-it/dokpod/issues/133)) ([7f7b712](https://github.com/altivy-it/dokpod/commit/7f7b71286aeac5647ff9db33afafc091d9dc989a))

## [0.5.1](https://github.com/altivy-it/dokpod/compare/v0.5.0...v0.5.1) (2026-11-07)


### Corrigido

* **release:** aplique o groundwork 0.11.2 e limite o last-release-sha ([#128](https://github.com/altivy-it/dokpod/issues/128)) ([fa18cbb](https://github.com/altivy-it/dokpod/commit/fa18cbb1c0d55610ae2c1d07a1e3ad78c957ee22))

## [0.5.0](https://github.com/altivy-it/dokpod/compare/v0.4.0...v0.5.0) (2026-11-07)


### Adicionado

* **api:** avise quando houver nova versão de imagem no registro (spec 025 US1) ([#116](https://github.com/altivy-it/dokpod/issues/116)) ([a0cb355](https://github.com/altivy-it/dokpod/commit/a0cb35559270b4e366836724ee4bb2b6c1b33621))


### Corrigido

* **deps:** use as imagens .NET 10.0.14 com correção da GHSA-p3jp-9v83-76w9 ([#117](https://github.com/altivy-it/dokpod/issues/117)) ([c984974](https://github.com/altivy-it/dokpod/commit/c9849743f5bc69727a44347afac0729e16bcd8d6))
* **release:** aceite CVEs do web e aplique o groundwork 0.11.0 ([#123](https://github.com/altivy-it/dokpod/issues/123)) ([3308e3f](https://github.com/altivy-it/dokpod/commit/3308e3f49ea614aa174e0876bb89ba174907c873))
* **release:** publique imagens e pacote Windows com a versão da tag ([#118](https://github.com/altivy-it/dokpod/issues/118)) ([22b68f3](https://github.com/altivy-it/dokpod/commit/22b68f3debad75b90a716367229d9fe7355a17c9))
* **release:** remova o apt das imagens e mantenha o Release PR sobre a main ([#122](https://github.com/altivy-it/dokpod/issues/122)) ([9166a89](https://github.com/altivy-it/dokpod/commit/9166a899ff37e714b6ac10db042539688967f727))

## [0.4.0](https://github.com/altivy-it/dokpod/compare/v0.3.2...v0.4.0) (2026-11-05)


### Adicionado

* **api:** avise quando houver nova versão de imagem no registro (spec 025 US1) ([#116](https://github.com/altivy-it/dokpod/issues/116)) ([f311a83](https://github.com/altivy-it/dokpod/commit/f311a83ed1c295f35971bfb74df9ff581ead3c19))


### Corrigido

* **deps:** use as imagens .NET 10.0.14 com correção da GHSA-p3jp-9v83-76w9 ([#117](https://github.com/altivy-it/dokpod/issues/117)) ([108401c](https://github.com/altivy-it/dokpod/commit/108401cfb25c8ee28362afb0e61ae864b48206af))
* **release:** publique imagens e pacote Windows com a versão da tag ([#118](https://github.com/altivy-it/dokpod/issues/118)) ([b07faf1](https://github.com/altivy-it/dokpod/commit/b07faf142e1c698b1e95385cffd378072a196fd2))
* **release:** remova o apt das imagens e mantenha o Release PR sobre a main ([#122](https://github.com/altivy-it/dokpod/issues/122)) ([41f5c7f](https://github.com/altivy-it/dokpod/commit/41f5c7f716ec6e191af2cf46e8905c11a5c4a26e))

## [0.3.2](https://github.com/altivy-it/dokpod/compare/v0.3.1...v0.3.2) (2026-11-02)


### Corrigido

* **repo:** aplique o groundwork 0.6.2 no pipeline de release (spec 024) ([#111](https://github.com/altivy-it/dokpod/issues/111)) ([93a19ac](https://github.com/altivy-it/dokpod/commit/93a19acd6953af2b49869f3e4ca81c950553e364))

## [0.3.1](https://github.com/altivy-it/dokpod/compare/v0.3.0...v0.3.1) (2026-11-02)


### Corrigido

* **deps:** atualize o Angular para 22.2.4 e as ferramentas para 22.2.5 ([#109](https://github.com/altivy-it/dokpod/issues/109)) ([8e01420](https://github.com/altivy-it/dokpod/commit/8e0142052a4c9d33de811b87cbc1ddf89339379f))

## [0.3.0](https://github.com/altivy-it/dokpod/compare/v0.2.0...v0.3.0) (2026-11-01)


### Adicionado

* **api:** conclua a exportação da auditoria ao SIEM (spec 027 T033–T039) ([#102](https://github.com/altivy-it/dokpod/issues/102)) ([19b2950](https://github.com/altivy-it/dokpod/commit/19b29502ed30921a9c11d052d56da6c99de1593a))
* **api:** envie a trilha de auditoria ao SIEM por OTLP/HTTP (spec 027 US3) ([#101](https://github.com/altivy-it/dokpod/issues/101)) ([075ea74](https://github.com/altivy-it/dokpod/commit/075ea74685b32fe760cf6157d7f5c67856db229e))
* **api:** envie a trilha de auditoria ao SIEM por syslog com TLS (spec 027 US1) ([#99](https://github.com/altivy-it/dokpod/issues/99)) ([343cf6a](https://github.com/altivy-it/dokpod/commit/343cf6a447b306d7de8ac7fa7b4d33972c2a1c73))
* **api:** prepare a fundação da exportação da auditoria ao SIEM (spec 027 T002–T013) ([#98](https://github.com/altivy-it/dokpod/issues/98)) ([fa73d5b](https://github.com/altivy-it/dokpod/commit/fa73d5b0075fa84c62dfd29a069b208ee36e34a5))
* **api:** prepare a fundação do aviso de nova versão de imagem (spec 025 T002–T008) ([#104](https://github.com/altivy-it/dokpod/issues/104)) ([8bc426c](https://github.com/altivy-it/dokpod/commit/8bc426c1ff612ff64c7c5c15ba06cce11250b6a6))
* **api:** preserve a exportação ao SIEM com o destino fora (spec 027 US2) ([#100](https://github.com/altivy-it/dokpod/issues/100)) ([5b3cd2a](https://github.com/altivy-it/dokpod/commit/5b3cd2a00a3cc8d6669f828a668a2ddcaef19651))
* **api:** publique a imagem Business com a chave de produção (spec 031 T061) ([#94](https://github.com/altivy-it/dokpod/issues/94)) ([a52e5ff](https://github.com/altivy-it/dokpod/commit/a52e5ff5f6a30aa4c25a844218ea91637b0977b4))


### Corrigido

* **ci:** aceite no Gitleaks a lista de chaves da mensagem do commit 8bc426c ([#105](https://github.com/altivy-it/dokpod/issues/105)) ([b254d1b](https://github.com/altivy-it/dokpod/commit/b254d1be9c1434f866c5fd6dced705dd51594090))

## [0.2.0](https://github.com/altivy-it/dokpod/compare/v0.1.1...v0.2.0) (2026-10-31)


### Adicionado

* **api:** aplique tolerância e restrição da licença Business (spec 031 US4) ([#90](https://github.com/altivy-it/dokpod/issues/90)) ([483752f](https://github.com/altivy-it/dokpod/commit/483752f655bd2ada450bebc70aa6ede2eba41e34))
* **api:** apure nodes equivalentes por host na janela de 30 dias (spec 031 US3) ([#89](https://github.com/altivy-it/dokpod/issues/89)) ([09b4e04](https://github.com/altivy-it/dokpod/commit/09b4e049e022a18ec966a1d9391d8c6e076fdbd6))
* **api:** crie a fundação do licenciamento Business da spec 031 ([#86](https://github.com/altivy-it/dokpod/issues/86)) ([46c37b4](https://github.com/altivy-it/dokpod/commit/46c37b4c6e4c406aba7b88c6a393d7d4a80be818))
* **api:** empacote o verificador e valide a CLI de emissão (spec 031 US5) ([#93](https://github.com/altivy-it/dokpod/issues/93)) ([4b2ca1d](https://github.com/altivy-it/dokpod/commit/4b2ca1dd7e4370ac7f1c93bd46f2db1b088b1d7d))
* **api:** exporte e verifique o relatório de apuração da licença Business (spec 031 Fase 9) ([#92](https://github.com/altivy-it/dokpod/issues/92)) ([5c3ac48](https://github.com/altivy-it/dokpod/commit/5c3ac4878c368462781c3e44674b654baf8d9908))
* **api:** garanta a CE sem licença e sem comunicação externa (spec 031 US1) ([#87](https://github.com/altivy-it/dokpod/issues/87)) ([d4f916d](https://github.com/altivy-it/dokpod/commit/d4f916db0529f03057bd95863f882f6dac1a090f))
* **api:** importe a revogação offline e suporte rotação de chave (spec 031 US6) ([#91](https://github.com/altivy-it/dokpod/issues/91)) ([1b4a5d7](https://github.com/altivy-it/dokpod/commit/1b4a5d7f663a421ed3856ef161eb9102d6ba1d77))
* **api:** importe e verifique a licença Business offline (spec 031 US2) ([#88](https://github.com/altivy-it/dokpod/issues/88)) ([19d9376](https://github.com/altivy-it/dokpod/commit/19d937682d9dfecd87ec6862c767be1167872092))
* **contracts:** crie o verificador Dokpod.Licensing e publique a API de licenciamento ([#84](https://github.com/altivy-it/dokpod/issues/84)) ([40409b1](https://github.com/altivy-it/dokpod/commit/40409b199f65e2b6bdf0d6eae2e19958a3bcfe4a))

## [0.1.1](https://github.com/altivy-it/dokpod/compare/v0.1.0...v0.1.1) (2026-10-30)


### Corrigido

* **api:** filtre as leituras por scope com uma só consulta de grants ([#66](https://github.com/altivy-it/dokpod/issues/66)) ([021a9a2](https://github.com/altivy-it/dokpod/commit/021a9a23abc2b06d778ae36f7d4bc70e34ba1753))

## 0.1.0 (2026-10-29)


### Adicionado

* add Gitleaks secret scanning hook and update documentation ([#2](https://github.com/altivy-it/dokpod/issues/2)) ([8a8c01d](https://github.com/altivy-it/dokpod/commit/8a8c01de83ba882a202a3faa8012a39fd59fccbd))
* **agent:** kit de qualificação do agente Windows (spec 006) ([#43](https://github.com/altivy-it/dokpod/issues/43)) ([494408e](https://github.com/altivy-it/dokpod/commit/494408e89431aeabcc746a2b2f27d8cf5fe57192))
* **audit:** Governança → Auditoria (spec 017) ([#22](https://github.com/altivy-it/dokpod/issues/22)) ([32e9c0e](https://github.com/altivy-it/dokpod/commit/32e9c0e8e8ae82d5c56b0d68e9130916f33b6156))
* **configuracoes:** Governança → Configurações (spec 022) ([#27](https://github.com/altivy-it/dokpod/issues/27)) ([a6701c3](https://github.com/altivy-it/dokpod/commit/a6701c373b918a94943b78e14097963f054d5167))
* **console:** use o símbolo D na cor da marca, igual ao login ([#38](https://github.com/altivy-it/dokpod/issues/38)) ([97ee98d](https://github.com/altivy-it/dokpod/commit/97ee98d9bdfc7a55863985f5a3394353d79c816a))
* governança de alertas (spec 016) e consolidação dos PRs abertos ([#11](https://github.com/altivy-it/dokpod/issues/11)-[#20](https://github.com/altivy-it/dokpod/issues/20)) ([#21](https://github.com/altivy-it/dokpod/issues/21)) ([79c35d7](https://github.com/altivy-it/dokpod/commit/79c35d73df43c28e18a684068e35915890634221))
* **keycloak:** tema de login no design system do console ([#36](https://github.com/altivy-it/dokpod/issues/36)) ([7496a39](https://github.com/altivy-it/dokpod/commit/7496a39de4ab798e07d1d53b7c38c7a912b8e363))
* **pods:** Operação → Pods (spec 021) ([#26](https://github.com/altivy-it/dokpod/issues/26)) ([982448c](https://github.com/altivy-it/dokpod/commit/982448c6e5840792054c45fc352119dbda963e04))
* **qualificacao:** qualificação na stack real e 8 correções (spec 023) ([#29](https://github.com/altivy-it/dokpod/issues/29)) ([cd674fc](https://github.com/altivy-it/dokpod/commit/cd674fcb6d4ed53465a7e0c8068a8159bfe5e302))
* **redes:** Operação → Redes (spec 019) ([#24](https://github.com/altivy-it/dokpod/issues/24)) ([b567a23](https://github.com/altivy-it/dokpod/commit/b567a239bbb57489cdb412e397f8b60c1fcaccad))
* **registros:** Infraestrutura → Registros (spec 020) ([#25](https://github.com/altivy-it/dokpod/issues/25)) ([2867c25](https://github.com/altivy-it/dokpod/commit/2867c2598e88a6d05a0c399a9dd2d0f611879f58))
* **release:** qualificação de release Docker Linux (spec 005) — em andamento ([#30](https://github.com/altivy-it/dokpod/issues/30)) ([966a4ae](https://github.com/altivy-it/dokpod/commit/966a4ae13883244bf9b199ab4267a1bebe05badc))
* **volumes:** Operação → Volumes (spec 018) ([#23](https://github.com/altivy-it/dokpod/issues/23)) ([94ddc35](https://github.com/altivy-it/dokpod/commit/94ddc359a6f4d99dac2670af7c9438359bd92c70))


### Corrigido

* **agent:** calcule a CPU do container pelo tempo de parede ([#57](https://github.com/altivy-it/dokpod/issues/57)) ([d5dbcaf](https://github.com/altivy-it/dokpod/commit/d5dbcaf39e6bc01505fd046f490e13e7a35327f0))
* **api:** elimine 40001 da projeção e alertas enganosos da auditoria ([#53](https://github.com/altivy-it/dokpod/issues/53)) ([6c84722](https://github.com/altivy-it/dokpod/commit/6c84722db959d00e8b9b9b9cc9a23ed1c53573ee))
* **console:** faça o Sair encerrar a sessão e voltar à tela de entrada ([#37](https://github.com/altivy-it/dokpod/issues/37)) ([e5b7eba](https://github.com/altivy-it/dokpod/commit/e5b7eba504baa31ab048d8a925c6fe0663b52513))
* **deps:** bump @microsoft/signalr from 8.0.29 to 10.0.11 in /frontend/web in the npm-production group across 1 directory ([#45](https://github.com/altivy-it/dokpod/issues/45)) ([e51a966](https://github.com/altivy-it/dokpod/commit/e51a9666aee0660990fa6ba721e892eb34fc3276))
* **deps:** corrija js-yaml e fast-uri do console (Dependabot) ([#28](https://github.com/altivy-it/dokpod/issues/28)) ([d1e2780](https://github.com/altivy-it/dokpod/commit/d1e2780caa60336828a982c9622ea3576a5f09a5))
* **tools:** busque a policy UMA pelo nome exato no provisionamento ([#56](https://github.com/altivy-it/dokpod/issues/56)) ([52fdfc0](https://github.com/altivy-it/dokpod/commit/52fdfc0a9d9052888c1f72394cc95ee177fffc38))
* **web:** corrija os alertas do Dependabot do vite e do vitest ([#32](https://github.com/altivy-it/dokpod/issues/32)) ([07f6b19](https://github.com/altivy-it/dokpod/commit/07f6b198ee6f39dafb6f5d1d634b13b9de051dc3))

## Changelog

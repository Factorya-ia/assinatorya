# Assinatorya

> Plataforma de assinatura eletrônica de documentos com validade jurídica plena no Brasil, operada por **Instituto Innvicton Ltda** (CNPJ 23.285.285/0001-50), parte do ecossistema [Factorya](https://factorya.com.br).

🌐 Plataforma em produção: **[sign.factorya.com.br](https://sign.factorya.com.br)**

## Sobre o projeto

Assinatorya é um fork transparente e independentemente mantido do projeto open source [DocuSeal](https://github.com/docusealco/docuseal), distribuído sob licença **AGPL-3.0**. Customizações, hardening de segurança e adaptações ao ordenamento jurídico brasileiro foram aplicados pelo time da Factorya.

## Validade jurídica

Documentos assinados via Assinatorya têm validade jurídica plena, fundamentada em:

- **Medida Provisória n.º 2.200-2/2001, art. 10 §2º** — assinatura eletrônica em sentido amplo
- **Lei n.º 14.063/2020** — assinaturas simples, avançadas e qualificadas em atos jurídicos
- **Código Civil, art. 107 e 219** — princípio da liberdade de forma

A plataforma gera **assinatura eletrônica avançada** com:

1. Identificação do signatário por e-mail confirmado + 2FA
2. Hash criptográfico SHA-256 do documento original e resultado
3. Carimbo de tempo confiável (TSA RFC 3161 — freetsa.org)
4. Assinatura PKCS#7 do conjunto pelo certificado Assinatorya
5. Trilha de auditoria forense completa
6. Notarização externa diária via OpenTimestamps (Bitcoin blockchain)
7. URL pública de verificação (`/verify/{hash}`)

## Conformidade AGPL-3.0

Em cumprimento ao art. 13 da Licença AGPL-3.0, o código fonte modificado da Assinatorya está publicamente disponível neste repositório. As modificações em relação ao projeto upstream estão documentadas em [PATCHES.md](PATCHES.md).

O copyright original do projeto DocuSeal (DocuSeal Inc.) é preservado nos arquivos `LICENSE` e `NOTICE`. A Assinatorya não reivindica autoria do código base, apenas das customizações documentadas.

## Conformidade LGPD

A operação da Assinatorya pelo Instituto Innvicton Ltda observa integralmente a Lei n.º 13.709/2018 (LGPD):

- Termos de Uso: https://sign.factorya.com.br/termos.html
- Política de Privacidade: https://sign.factorya.com.br/privacidade.html
- Encarregado (DPO): dpo@factorya.com.br

## Governança e manutenção

A Assinatorya é mantida pelo time AIOX da Factorya, com agente dedicado `assinatorya-keeper` responsável por:

- Sincronização periódica com upstream DocuSeal
- Aplicação de patches de segurança críticos em até 48h
- Monitoramento de validade dos certificados PKCS
- Verificação semanal de integridade do audit trail

## Contato

- **Operador:** Instituto Innvicton Ltda · CNPJ 23.285.285/0001-50
- **Endereço:** Rua 616, n.º 78, Sala 1702, Tabuleiro, Itapema/SC, CEP 88220-000
- **Suporte técnico:** contato@factorya.com.br
- **Encarregado de dados (DPO):** dpo@factorya.com.br

## Licença

Este projeto, como fork do DocuSeal, é distribuído sob a [GNU Affero General Public License v3.0 (AGPL-3.0)](LICENSE). Consulte o arquivo `LICENSE` para detalhes.

---

*Assinatorya by Factorya — Assinatura digital com validade jurídica para o Brasil.*

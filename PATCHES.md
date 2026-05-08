# Patches Aplicados ao DocuSeal Upstream

Este documento lista todas as customizações aplicadas pelo time Factorya ao código DocuSeal, em conformidade com o art. 13 da AGPL-3.0.

## Visão geral

Os patches são aplicados em runtime via script `assinatorya-init.sh` que executa antes do Puma start. Isso permite manter o `Gemfile.lock` e estrutura de arquivos do upstream intactos, facilitando merge de updates.

## Categorias

### 1. White-label completo

- Substituição de "DocuSeal" por "Assinatorya" em todas as views ERB, locales YAML, constantes Ruby, e strings de PDF gerado.
- Logo SVG/PNG customizado azul gradient (#0062FF → #00D4FF).
- Theme DaisyUI override com paleta Factorya.
- Footer "Powered by Assinatorya by Factorya".
- Landing page customizada com proposta de valor BR.

### 2. Validade jurídica BR

- Banner de aceite expresso citando MP 2.200-2/2001 §2º e Lei 14.063/2020 antes do botão "Assinar".
- 2FA por e-mail obrigatório em todos os templates (anti-impersonação).
- Integração TSA RFC 3161 com freetsa.org como timestamp authority externa.
- Certificado PKCS#12 self-signed "Assinatorya by Factorya" para assinatura criptográfica do PDF.
- Audit trail PDF com logo e marca Assinatorya, mensagem "Assinado pela Assinatorya by Factorya".

### 3. Verificação pública

- Endpoint `GET /verify/:hash` que retorna status, signatários, hash original/resultado em JSON ou HTML.
- Página HTML de verificação consumível por qualquer perito ou contraparte.

### 4. Compliance LGPD

- Páginas estáticas `/termos.html` e `/privacidade.html` em conformidade com LGPD e MP 2.200-2.
- DPO designado (dpo@factorya.com.br) com base legal LGPD documentada.

### 5. Hardening

- HTTP headers customizados (Server: Assinatorya, X-Powered-By removido).
- Audit log append-only via `chattr +a` no host.
- Notarização diária via OpenTimestamps (Bitcoin blockchain) — defesa contra adulteração retroativa.
- SECRET_KEY_BASE em arquivo externo `/root/.assinatorya.env` (chmod 600), fora do compose.

### 6. Metadados PDF

- `HexaPDF::Document.write` patched para forçar `/Producer = "Assinatorya by Factorya"`, `/Creator = "Assinatorya"`, removendo metadados upstream.

## Como aplicar localmente

```bash
docker compose up -d docuseal-factorya
# init script aplica todos os patches em ~5 segundos no boot
```

## Como diferenciar do upstream

```bash
diff -r upstream/docuseal/app /var/lib/docker/volumes/.../app
```

## Histórico de versões aplicadas

| Versão Assinatorya | Versão DocuSeal upstream | Data | Notas |
|---|---|---|---|
| 1.0.0 | 1.x.x | 2026-04-07 | Fork inicial, white-label |
| 1.1.0 | 1.x.x | 2026-05-08 | Onda 1: validade jurídica + zero DocuSeal |
| 1.2.0 | 1.x.x | 2026-05-08 | Onda 2: hardening + LGPD + notarização |
| 1.3.0 | 1.x.x | 2026-05-08 | Onda 3: repo público AGPL + governança |

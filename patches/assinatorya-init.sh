#!/bin/sh
# Assinatorya White-Label & Validade Jurídica Init Script — v2
# Fork transparente do DocuSeal community AGPL-3.0
# Patches aplicados a cada boot do container

echo "[Assinatorya] Aplicando white-label patches v2..."

# ============================================================
# 1. UI — substituir DocuSeal em views
# ============================================================
find /app/app/views -name '*.erb' -exec sed -i \
  -e 's/DocuSeal | Open Source Document Signing/Assinatorya | Assinatura Digital com Validade Jurídica/g' \
  -e 's/| DocuSeal/| Assinatorya/g' \
  -e "s/DocuSeal<\/h1>/Assinatorya<\/h1>/g" \
  -e "s/DocuSeal<\/span>/Assinatorya<\/span>/g" \
  -e "s/'DocuSeal'/'Assinatorya'/g" \
  -e 's/og:site_name" content="DocuSeal"/og:site_name" content="Assinatorya"/g' \
  -e 's/@docusealco/@factoryaai/g' \
  -e 's/docusealco/factoryaai/g' \
  -e 's|https://docuseal.com/sign_up|https://factorya.com.br|g' \
  -e 's|https://github.com/factoryaai/docuseal/releases|#|g' \
  -e 's|https://github.com/factoryaai/docuseal|https://github.com/Factorya-ia/assinatorya|g' \
  -e 's/Docuseal document forms/Formulários Assinatorya/g' \
  -e 's/are optimized for screens of all sizes/são otimizados para telas de todos os tamanhos/g' \
  -e "s/welcome_to_docuseal/welcome_to_assinatorya/g" \
  -e "s/unlock_with_docuseal_pro/unlock_with_assinatorya_pro/g" \
  -e "s/unlock_more_user_roles_with_docuseal_pro/unlock_more_user_roles_with_assinatorya_pro/g" \
  -e "s/docuseal_trusted_signature/assinatorya_trusted_signature/g" \
  -e "s/connect_to_docuseal_mcp/connect_to_assinatorya_mcp/g" \
  -e "s/part_of_docuseals_21/part_of_assinatoryas_21/g" \
  {} +

# ============================================================
# 2. Constants
# ============================================================
sed -i \
  -e "s/PRODUCT_NAME = 'DocuSeal'/PRODUCT_NAME = 'Assinatorya'/" \
  -e "s|PRODUCT_URL = 'https://www.docuseal.com'|PRODUCT_URL = 'https://factorya.com.br'|" \
  -e "s|GITHUB_URL = 'https://github.com/docusealco/docuseal'|GITHUB_URL = 'https://github.com/Factorya-ia/assinatorya'|" \
  -e "s|DISCORD_URL = 'https://discord.gg/qygYCDGck9'|DISCORD_URL = 'https://factorya.com.br'|" \
  -e "s|TWITTER_URL = 'https://twitter.com/docusealco'|TWITTER_URL = 'https://factorya.com.br'|" \
  -e "s/TWITTER_HANDLE = '@docusealco'/TWITTER_HANDLE = '@factoryaai'/" \
  -e "s/SUPPORT_EMAIL = 'support@docuseal.com'/SUPPORT_EMAIL = 'contato@factorya.com.br'/" \
  /app/lib/docuseal.rb

# ============================================================
# 3. i18n locales
# ============================================================
find /app/config/locales -name '*.yml' -exec sed -i \
  -e 's/DocuSeal/Assinatorya/g' \
  -e 's/docuseal/assinatorya/g' \
  {} +

# ============================================================
# 4. Powered_by footer
# ============================================================
cat > /app/app/views/shared/_powered_by.html.erb << 'POWERED_EOF'
<div class="text-center px-2 text-xs">
  <a href="https://factorya.com.br" class="underline" style="color: #0062FF;">Assinatorya by Factorya</a>
</div>
POWERED_EOF

# ============================================================
# 5. Remove GitHub star button
# ============================================================
cat > /app/app/views/shared/_github_button.html.erb << 'GHEOF'
GHEOF

# ============================================================
# 6. Landing page custom
# ============================================================
if [ -f /assinatorya-assets/landing.html.erb ]; then
  cp /assinatorya-assets/landing.html.erb /app/app/views/pages/landing.html.erb
fi

# ============================================================
# 7. Navbar
# ============================================================
sed -i \
  -e 's|https://docuseal.com/sign_up|https://factorya.com.br|g' \
  -e 's/DocuSeal/Assinatorya/g' \
  /app/app/views/shared/_navbar.html.erb 2>/dev/null

# ============================================================
# 8. Logo SVG inline
# ============================================================
cat > /app/app/views/shared/_logo.html.erb << 'LOGO_EOF'
<svg class="<%= local_assigns[:class] %>" height="<%= local_assigns.fetch(:height, '37') %>" width="<%= local_assigns.fetch(:width, '37') %>" viewBox="0 0 32 32" xmlns="http://www.w3.org/2000/svg">
  <defs>
    <linearGradient id="sig-ig" x1="0%" y1="0%" x2="100%" y2="100%">
      <stop offset="0%" stop-color="#0062FF"/>
      <stop offset="100%" stop-color="#00D4FF"/>
    </linearGradient>
    <linearGradient id="sig-sg" x1="0%" y1="0%" x2="100%" y2="0%">
      <stop offset="0%" stop-color="#0062FF"/>
      <stop offset="100%" stop-color="#00D4FF"/>
    </linearGradient>
  </defs>
  <rect x="1" y="1" width="30" height="30" rx="7" fill="url(#sig-ig)" opacity="0.08"/>
  <rect x="1" y="1" width="30" height="30" rx="7" fill="none" stroke="url(#sig-ig)" stroke-width="1.5" opacity="0.2"/>
  <rect x="8" y="4" width="16" height="21" rx="2.5" fill="none" stroke="url(#sig-ig)" stroke-width="1.5"/>
  <path d="M18 4 L18 8 L24 8" fill="none" stroke="url(#sig-ig)" stroke-width="1.2" stroke-linecap="round" stroke-linejoin="round" opacity="0.5"/>
  <path d="M11 18 Q13 12, 15 16 Q16.5 18.5, 18 14 Q19 12, 21 13" fill="none" stroke="url(#sig-sg)" stroke-width="1.5" stroke-linecap="round" stroke-linejoin="round"/>
  <circle cx="22" cy="23" r="5.5" fill="url(#sig-ig)"/>
  <path d="M19.5 23 L21.2 24.7 L24.5 21.3" fill="none" stroke="white" stroke-width="1.5" stroke-linecap="round" stroke-linejoin="round"/>
</svg>
LOGO_EOF

# ============================================================
# 9. Logos start_form / submit_form
# ============================================================
cat > /app/app/views/start_form/_docuseal_logo.html.erb << 'STARTLOGO_EOF'
<a href="/" class="flex justify-center items-center">
  <span class="mr-3">
    <%= render 'shared/logo', width: '50px', height: '50px' %>
  </span>
  <h1 class="text-5xl font-bold text-center" style="background: linear-gradient(135deg, #0062FF, #00D4FF); -webkit-background-clip: text; -webkit-text-fill-color: transparent;">Assinatorya</h1>
</a>
STARTLOGO_EOF

cat > /app/app/views/submit_form/_docuseal_logo.html.erb << 'SUBMITLOGO_EOF'
<a href="/" class="flex justify-center items-center">
  <span class="mr-3">
    <%= render 'shared/logo', width: '40px', height: '40px' %>
  </span>
  <span class="text-3xl font-bold" style="background: linear-gradient(135deg, #0062FF, #00D4FF); -webkit-background-clip: text; -webkit-text-fill-color: transparent;">Assinatorya</span>
</a>
SUBMITLOGO_EOF

# Vue logo cor
sed -i 's/#e97a42/#0062FF/g' /app/app/javascript/template_builder/logo.vue 2>/dev/null

# ============================================================
# 10. Theme CSS Override (azul Assinatorya)
# ============================================================
CSS_FILE=$(ls /app/public/packs/css/application-*.css 2>/dev/null | grep -v '.map' | grep -v '.gz' | grep -v '.br' | head -1)
if [ -n "$CSS_FILE" ]; then
  cat >> "$CSS_FILE" << 'THEME_CSS'
[data-theme="docuseal"], :root {
  --p: 218 100% 50%; --pf: 218 100% 42%; --pc: 0 0% 100%;
  --s: 191 100% 50%; --sf: 191 100% 42%; --sc: 0 0% 100%;
  --a: 218 100% 50%; --af: 218 100% 42%; --ac: 0 0% 100%;
  --n: 220 20% 20%; --nf: 220 20% 14%; --nc: 220 10% 90%;
  --b1: 220 20% 98%; --b2: 220 15% 95%; --b3: 220 10% 91%; --bc: 220 20% 20%;
  --in: 198 93% 60%; --su: 158 64% 52%; --wa: 43 96% 56%; --er: 0 91% 71%;
  --rounded-box: 0.75rem; --rounded-btn: 0.5rem; --rounded-badge: 1.9rem;
}
.btn-neutral { --btn-color: #0062FF !important; }
.btn-primary, a.btn-primary, button.btn-primary {
  background: linear-gradient(135deg, #0062FF, #0050DD) !important;
  border-color: #0062FF !important; color: white !important;
}
.btn-primary:hover { background: linear-gradient(135deg, #0050DD, #003FBB) !important; }
a.link, a.link-primary, .link-primary { color: #0062FF !important; }
.active, .menu-active, .tab-active { color: #0062FF !important; }
.badge-primary { background-color: #0062FF !important; border-color: #0062FF !important; color: white !important; }
*:focus-visible { outline-color: #0062FF !important; }
.toggle:checked, .checkbox:checked { --chkbg: #0062FF !important; border-color: #0062FF !important; }
.progress-primary::-webkit-progress-value { background-color: #0062FF !important; }
.tab-bordered.tab-active { border-color: #0062FF !important; }
.alert-info { --alert-bg: #EFF6FF; --alert-border: #0062FF; }
svg [style*="color: #e97a42"], svg [style*="color:#e97a42"] { color: #0062FF !important; }
THEME_CSS

  FORM_CSS=$(ls /app/public/packs/css/form-*.css 2>/dev/null | grep -v '.map' | grep -v '.gz' | grep -v '.br' | head -1)
  if [ -n "$FORM_CSS" ]; then
    cat >> "$FORM_CSS" << 'FORM_THEME_CSS'
[data-theme="docuseal"], :root {
  --p: 218 100% 50%; --pf: 218 100% 42%; --pc: 0 0% 100%;
  --b1: 220 20% 98%; --bc: 220 20% 20%;
}
.btn-primary, a.btn-primary, button.btn-primary {
  background: linear-gradient(135deg, #0062FF, #0050DD) !important;
  border-color: #0062FF !important; color: white !important;
}
FORM_THEME_CSS
  fi
fi

# Patch JS color
JS_FILE=$(ls /app/public/packs/js/application-*.js 2>/dev/null | grep -v '.map' | grep -v '.gz' | grep -v '.br' | head -1)
if [ -n "$JS_FILE" ]; then
  sed -i 's/#e97a42/#0062FF/g; s/e97a42/0062FF/g' "$JS_FILE"
fi

# ============================================================
# 11. Favicon e ícones
# ============================================================
for f in favicon.svg logo.svg favicon.ico favicon-16x16.png favicon-32x32.png favicon-96x96.png apple-icon-180x180.png; do
  [ -f /assinatorya-assets/$f ] && cp /assinatorya-assets/$f /app/public/$f
done

# ============================================================
# 12. Head tags
# ============================================================
cat > /app/app/views/layouts/_head_tags.html.erb << 'HEAD_EOF'
<title>
  <%= content_for(:html_title) || (signed_in? ? 'Assinatorya' : 'Assinatorya | Assinatura Digital') %>
</title>
<%= render 'shared/meta' %>
HEAD_EOF

# Meta tags
sed -i \
  -e "s/DocuSeal/Assinatorya/g" \
  -e "s/Open Source Document Signing/Assinatura Digital/g" \
  -e "s/open source documents software/assinatura digital/g" \
  -e "s/docuseal.com/factorya.com.br/g" \
  /app/app/views/shared/_meta.html.erb 2>/dev/null

# Layouts
for layout in /app/app/views/layouts/application.html.erb /app/app/views/layouts/form.html.erb /app/app/views/layouts/plain.html.erb; do
  sed -i 's/DocuSeal/Assinatorya/g' "$layout" 2>/dev/null
done

# Settings nav (remove version badge)
sed -i \
  -e 's|<a href="#" target="_blank" class="badge badge-outline.*</a>||g' \
  -e 's/DocuSeal/Assinatorya/g' \
  /app/app/views/shared/_settings_nav.html.erb 2>/dev/null

# ============================================================
# 13. Public registration (multi-tenant signup)
# ============================================================
[ -f /assinatorya-assets/registrations_controller.rb ] && \
  cp /assinatorya-assets/registrations_controller.rb /app/app/controllers/registrations_controller.rb

if [ -f /assinatorya-assets/registrations_new.html.erb ]; then
  mkdir -p /app/app/views/registrations
  cp /assinatorya-assets/registrations_new.html.erb /app/app/views/registrations/new.html.erb
fi

if ! grep -q 'Assinatorya: Public registration' /app/config/routes.rb; then
  sed -i '/^  ActiveSupport.run_load_hooks(:routes, self)/i\
\
  # Assinatorya: Public registration\
  resource :registration, only: %i[new create]' /app/config/routes.rb
fi

# Devise sessions custom + plain layout
[ -f /assinatorya-assets/sessions_new.html.erb ] && \
  cp /assinatorya-assets/sessions_new.html.erb /app/app/views/devise/sessions/new.html.erb

if ! grep -q 'Assinatorya: plain layout for login' /app/config/initializers/devise.rb 2>/dev/null; then
  cat >> /app/config/initializers/devise.rb << 'PLAINLOGIN'

# Assinatorya: plain layout for login
Rails.application.config.to_prepare do
  Devise::SessionsController.layout 'plain'
  Devise::PasswordsController.layout 'plain'
end
PLAINLOGIN
fi

# ============================================================
# 14. Legal pages (Termos, Privacidade)
# ============================================================
for f in termos.html privacidade.html; do
  [ -f /assinatorya-assets/$f ] && cp /assinatorya-assets/$f /app/public/$f
done

# ============================================================
# 15. PDF logo + audit trail rebrand
# ============================================================
if [ -f /assinatorya-assets/assinatorya-logo.png ]; then
  cp /assinatorya-assets/assinatorya-logo.png /app/lib/pdf_icons/logo.png
  cp /assinatorya-assets/assinatorya-logo.png /app/lib/pdf_icons/stamp-logo.png
fi

sed -i "s/Signed with DocuSeal\\.com/Assinado pela Assinatorya by Factorya/g" \
  /app/lib/submissions/generate_audit_trail.rb \
  /app/lib/submissions/generate_result_attachments.rb 2>/dev/null

sed -i "s/text: 'DocuSeal',/text: 'Assinatorya',/g; /text: 'Assinatorya',/,/text_align: :left/ s/width: 100,/width: 180,/" \
  /app/lib/submissions/generate_audit_trail.rb 2>/dev/null

# Aumentar logo no audit (40 -> 56)
sed -i "s/column.image(PdfIcons.logo_io, width: 40, height: 40,/column.image(PdfIcons.logo_io, width: 56, height: 56,/" \
  /app/lib/submissions/generate_audit_trail.rb 2>/dev/null

# Aumentar font_size do nome (20 -> 22)
sed -i "/text: 'Assinatorya',/,/text_align: :left/ s/font_size: 20,/font_size: 22,/" \
  /app/lib/submissions/generate_audit_trail.rb 2>/dev/null

# ============================================================
# 16. Sed completo no fonte — todo .rb com 'DocuSeal' não-essencial
# ============================================================
# Substituir DocuSeal em comentários, strings em /app/app, /app/lib (exceto LICENSE)
find /app/app /app/lib -name '*.rb' \( -not -name 'LICENSE*' \) -exec sed -i \
  -e "s/# DocuSeal/# Assinatorya/g" \
  -e 's/"DocuSeal"/"Assinatorya"/g' \
  -e "s/Powered by DocuSeal/Powered by Assinatorya/g" \
  {} +

# ============================================================
# 17. Banner de aceite expresso na tela de assinatura
# ============================================================
if [ -f /assinatorya-assets/_assinatorya_aceite.html.erb ]; then
  cp /assinatorya-assets/_assinatorya_aceite.html.erb /app/app/views/submit_form/_assinatorya_aceite.html.erb
  # Inserir o partial no submit_form/show.html.erb antes do botão de submit, se ainda não inserido
  if [ -f /app/app/views/submit_form/show.html.erb ] && ! grep -q "assinatorya_aceite" /app/app/views/submit_form/show.html.erb; then
    # Buscar a tag <div class="form-action ou similar e inserir o partial antes
    sed -i "s|</main>|<%= render 'assinatorya_aceite' if @submitter \&\& !@submitter.completed_at \&\& @submitter.submission \&\& @submitter.submission.template %>\n</main>|" /app/app/views/submit_form/show.html.erb 2>/dev/null
  fi
fi

# ============================================================
# 18. Ruby initializers — middleware HTTP headers + PDF metadata
# ============================================================
if [ -f /assinatorya-assets/assinatorya_server_middleware.rb ]; then
  cp /assinatorya-assets/assinatorya_server_middleware.rb /app/config/initializers/assinatorya_server_middleware.rb
fi

if [ -f /assinatorya-assets/assinatorya_pdf_metadata.rb ]; then
  cp /assinatorya-assets/assinatorya_pdf_metadata.rb /app/config/initializers/assinatorya_pdf_metadata.rb
fi

# ============================================================
# 19. Verify controller (URL pública /verify/{hash})
# ============================================================
if [ -f /assinatorya-assets/verify_controller.rb ]; then
  cp /assinatorya-assets/verify_controller.rb /app/app/controllers/verify_controller.rb
  if ! grep -q 'verify#show' /app/config/routes.rb; then
    sed -i '/^  ActiveSupport.run_load_hooks(:routes, self)/i\
\
  # Assinatorya: URL pública de verificação\
  get "/verify/:hash", to: "verify#show", as: :verify\
  get "/verify", to: redirect("/verify/info")' /app/config/routes.rb
  fi
fi

# ============================================================
# 20. PKCS#7 self-signed cert
# ============================================================
if [ -f /assinatorya-assets/assinatorya.p12 ]; then
  mkdir -p /data/certs
  cp /assinatorya-assets/assinatorya.p12 /data/certs/assinatorya.p12
  cp /assinatorya-assets/assinatorya.cert.pem /data/certs/assinatorya.cert.pem 2>/dev/null
fi

echo "[Assinatorya] Todos os patches v2 aplicados (Onda 1)."
exec "$@"

# Assinatorya: endpoint público de verificação de documento
# GET /verify/:hash → status, signatários, audit, hash original/resultado

class VerifyController < ActionController::Base
  layout 'plain' if respond_to?(:layout)
  skip_before_action :verify_authenticity_token, raise: false

  def show
    hash = params[:hash].to_s.gsub(/[^A-Za-z0-9+\/=_-]/, '')
    if hash.length < 16
      return render_response(status: 'invalid', message: 'Hash inválido')
    end

    # Procurar submission cujo audit_trail tem hash = hash dado
    # ou cujo documento assinado bate com SHA256
    submission = find_submission_by_hash(hash)

    if submission.nil?
      return render_response(status: 'not_found', message: 'Documento não localizado')
    end

    submitters = submission.submitters.map do |s|
      {
        nome: s.name,
        papel: s.metadata['role'],
        email: s.email,
        assinado_em: s.completed_at&.iso8601,
        ip: s.ip,
        timezone: s.timezone
      }
    end

    completed = submission.submitters.all? { |s| s.completed_at.present? }

    render_response(
      status: completed ? 'assinado' : 'pendente',
      documento: submission.template&.name,
      total_signatarios: submission.submitters.count,
      assinados: submission.submitters.where.not(completed_at: nil).count,
      criado_em: submission.created_at.iso8601,
      finalizado_em: submission.submitters.maximum(:completed_at)&.iso8601,
      hash_original: extract_original_hash(submission),
      hash_resultado: extract_result_hash(submission),
      signatarios: submitters,
      verificado_em: Time.current.iso8601,
      plataforma: 'Assinatorya by Factorya',
      base_legal: 'MP 2.200-2/2001 art. 10 §2º · Lei 14.063/2020'
    )
  end

  private

  def find_submission_by_hash(hash)
    Submission.find_by(slug: hash) ||
      Submitter.find_by(slug: hash)&.submission ||
      find_by_blob_checksum(hash)
  end

  def find_by_blob_checksum(hash)
    blob = ActiveStorage::Blob.find_by(checksum: hash)
    return nil unless blob
    attachment = ActiveStorage::Attachment.find_by(blob_id: blob.id, record_type: 'Submitter')
    Submitter.find_by(id: attachment&.record_id)&.submission
  end

  def extract_original_hash(sub)
    sub.template_schema_documents.first&.blob&.checksum
  end

  def extract_result_hash(sub)
    sub.submitters.last&.documents_attachments&.first&.blob&.checksum
  end

  def render_response(data)
    respond_to do |format|
      format.json { render json: data }
      format.html { render html: render_html_view(data).html_safe }
      format.any  { render json: data }
    end
  end

  def render_html_view(data)
    color = data[:status] == 'assinado' ? '#10B981' : (data[:status] == 'pendente' ? '#F59E0B' : '#EF4444')
    label = case data[:status]
            when 'assinado' then '✓ Documento Assinado'
            when 'pendente' then '⏳ Aguardando Assinaturas'
            when 'not_found' then '✕ Documento Não Localizado'
            else '? Erro de Verificação'
            end
    rows = (data[:signatarios] || []).map do |s|
      "<tr><td>#{ERB::Util.h s[:nome]}</td><td>#{ERB::Util.h s[:papel]}</td><td>#{s[:assinado_em] ? '<span style=\"color:#10B981\">✓</span> ' + s[:assinado_em] : '<span style=\"color:#F59E0B\">aguardando</span>'}</td></tr>"
    end.join

    <<~HTML
      <!DOCTYPE html>
      <html lang="pt-BR">
      <head>
        <meta charset="UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1">
        <title>Verificação de Documento — Assinatorya</title>
        <style>
          body { font-family: -apple-system, system-ui, Arial, sans-serif; max-width: 700px; margin: 40px auto; padding: 0 24px; color: #1a1a1a; }
          h1 { font-size: 22px; color: #0062FF; }
          .status { display: inline-block; padding: 8px 18px; border-radius: 999px; background: #{color}; color: white; font-weight: 600; font-size: 14px; }
          dl { display: grid; grid-template-columns: max-content 1fr; gap: 8px 16px; margin: 24px 0; font-size: 14px; }
          dt { font-weight: 600; color: #2C3E50; }
          dd { margin: 0; word-break: break-all; }
          table { width: 100%; border-collapse: collapse; margin-top: 14px; font-size: 13px; }
          th, td { padding: 8px 10px; border-bottom: 1px solid #E5E7EB; text-align: left; }
          th { background: #F9FAFB; color: #2C3E50; }
          .footer { margin-top: 40px; padding-top: 18px; border-top: 1px solid #E5E7EB; font-size: 11px; color: #6B7280; }
          .footer a { color: #0062FF; text-decoration: none; }
        </style>
      </head>
      <body>
        <h1>Verificação Pública de Documento</h1>
        <p><span class="status">#{label}</span></p>
        <dl>
          <dt>Documento</dt><dd>#{ERB::Util.h(data[:documento] || '-')}</dd>
          <dt>Criado em</dt><dd>#{data[:criado_em] || '-'}</dd>
          <dt>Finalizado em</dt><dd>#{data[:finalizado_em] || '-'}</dd>
          <dt>Hash original (SHA-256)</dt><dd>#{ERB::Util.h(data[:hash_original] || '-')}</dd>
          <dt>Hash resultado (SHA-256)</dt><dd>#{ERB::Util.h(data[:hash_resultado] || '-')}</dd>
          <dt>Verificado em</dt><dd>#{data[:verificado_em]}</dd>
        </dl>
        <h2 style="font-size: 16px; color: #2C3E50;">Signatários</h2>
        <table>
          <thead><tr><th>Nome</th><th>Papel</th><th>Status</th></tr></thead>
          <tbody>#{rows}</tbody>
        </table>
        <div class="footer">
          Verificação pública — Assinatorya by Factorya · #{data[:base_legal]} · <a href="/">sign.factorya.com.br</a>
        </div>
      </body>
      </html>
    HTML
  end
end

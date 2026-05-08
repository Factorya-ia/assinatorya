# Assinatorya: patch HexaPDF info dictionary para Producer/Creator/Author
# Garante que metadados do PDF gerado nunca mostrem "DocuSeal"

Rails.application.config.after_initialize do
  if defined?(HexaPDF::Document)
    HexaPDF::Document.prepend(Module.new do
      def write(*args, **kwargs)
        trailer.info[:Producer] = 'Assinatorya by Factorya'
        trailer.info[:Creator]  = 'Assinatorya'
        trailer.info[:Author] ||= 'Assinatorya'
        super(*args, **kwargs)
      end
    end)
  end
end

# Assinatorya: middleware Rack para limpar/sobrescrever HTTP headers
class AssinatoryaServerMiddleware
  def initialize(app)
    @app = app
  end

  def call(env)
    status, headers, body = @app.call(env)
    headers['Server'] = 'Assinatorya'
    headers.delete('X-Powered-By')
    [status, headers, body]
  end
end

Rails.application.config.middleware.insert_before(0, AssinatoryaServerMiddleware)

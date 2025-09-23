source "https://rubygems.org"

ruby '3.2.2'

# Rails
gem "rails", "~> 8.0.3"

# PostgreSQL
gem "pg", "~> 1.1"

# Servidor web
gem "puma", ">= 5.0"

# Serializadores JSON (Active Model Serializers)
gem "active_model_serializers", "~> 0.10.0"

# JSON APIs (JBuilder) - opcional
# gem "jbuilder"
gem 'graphql', '~> 2.0'
# Zona horaria para Windows
gem "tzinfo-data", platforms: %i[windows jruby]
gem 'graphiql-rails', group: :development
# Caché y colas
gem "solid_cache"
gem "solid_queue"
gem "solid_cable"

# Optimización de arranque
gem "bootsnap", require: false

# Despliegue en Docker
gem "kamal", require: false

# HTTP asset caching / X-Sendfile
gem "thruster", require: false

group :development, :test do
  # Debugging
  gem "debug", platforms: %i[mri windows], require: "debug/prelude"
  
  # Analizador de seguridad
  gem "brakeman", require: false
  
  # Estilado de código
  gem "rubocop-rails-omakase", require: false
end

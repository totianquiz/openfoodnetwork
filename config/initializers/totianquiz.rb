# frozen_string_literal: true

# Totianquiz (Pylon México): textos propios.
#
# config/totianquiz/locales/*.yml se cargan DESPUÉS de config/locales, así que
# sus claves reemplazan a las de Open Food Network sin modificar los archivos
# originales (las actualizaciones de OFN se siguen fusionando sin conflictos).
# Ver config/totianquiz/README.md.
totianquiz_locales = Rails.root.glob("config/totianquiz/locales/*.yml").sort
Rails.application.config.i18n.load_path += totianquiz_locales

# OFN guarda fragmentos de página en caché con una huella de
# config/locales/<idioma>.yml (lib/i18n_digests.rb). Se le suma la huella de
# nuestros archivos para que la caché se renueve cuando cambien.
totianquiz_digest = Digest::MD5.hexdigest(totianquiz_locales.map { |path| File.read(path) }.join)
digests = Rails.application.config.x.i18n_digests
digests.keys.each do |locale|
  digests[locale] = Digest::MD5.hexdigest("#{digests[locale]}#{totianquiz_digest}")
end

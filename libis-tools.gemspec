# frozen_string_literal: true

lib = File.expand_path('lib', __dir__)
$LOAD_PATH.unshift(lib) unless $LOAD_PATH.include?(lib)

require 'libis/tools/version'
require 'date'

Gem::Specification.new do |spec|
  spec.name          = 'libis-tools'
  spec.version       = ::Libis::Tools::VERSION
  spec.date          = Date.today.to_s

  spec.summary       = 'LIBIS toolbox.'
  spec.description   = 'Some tool classes for other LIBIS gems.'

  spec.authors       = ['Kris Dekeyser']
  spec.email         = ['kris.dekeyser@libis.be']
  spec.homepage      = 'https://github.com/libis/LIBIS_Tools'
  spec.license       = 'MIT'
  spec.required_ruby_version = '>= 3.4'

  spec.platform      = Gem::Platform::JAVA if defined?(RUBY_ENGINE) && RUBY_ENGINE == 'jruby'

  spec.files         = `git ls-files -z`.split("\x0")
  spec.bindir        = 'bin'
  spec.executables   = spec.files.grep(%r{^bin/}) { |f| File.basename(f) }
  spec.test_files    = spec.files.grep(%r{^(test|spec|features)/})

  spec.require_paths = ['lib']
  # spec.has_rdoc = 'yard'

  spec.add_development_dependency 'bundler', '> 4.1'

  spec.add_development_dependency 'awesome_print', '~> 1.9'
  spec.add_development_dependency 'equivalent-xml', '~> 0.6'
  spec.add_development_dependency 'rake', '~> 13.4'
  spec.add_development_dependency 'rspec', '~> 3.13'
  spec.add_development_dependency 'term-ansicolor', '~> 1.12'

  spec.add_runtime_dependency 'concurrent-ruby', '~> 1.3'
  spec.add_runtime_dependency 'csv', '~> 3.3.7'
  spec.add_runtime_dependency 'gyoku', '~> 1.4'
  spec.add_runtime_dependency 'logging', '~> 2.4'
  spec.add_runtime_dependency 'nokogiri', '~> 1.19'
  spec.add_runtime_dependency 'nori', '~> 2.9'
  spec.add_runtime_dependency 'recursive-open-struct', '~> 2.1'
  spec.add_runtime_dependency 'roo', '~> 2.10'
  spec.add_runtime_dependency 'roo-xls', '~> 1.2'
  spec.add_runtime_dependency 'simple_xlsx_reader', '~> 1.0'
  spec.add_runtime_dependency 'syslog', '~> 0.4'
  spec.add_runtime_dependency 'thor', '~> 1.5'
  spec.add_runtime_dependency 'tty-config', '~> 0.6'
  spec.add_runtime_dependency 'tty-prompt', '~> 0.23'
  spec.add_runtime_dependency 'yard', '~> 0.9'
end

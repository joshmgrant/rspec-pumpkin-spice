# frozen_string_literal: true

lib = File.expand_path('lib', __dir__)
$LOAD_PATH.unshift(lib) unless $LOAD_PATH.include?(lib)
require 'rspec_pumpkin_spice/version'

Gem::Specification.new do |spec|
  spec.name          = 'rspec-pumpkin-spice'
  spec.version       = RSpecPumpkinSpice::VERSION
  spec.authors       = ['Josh Grant']
  spec.email         = ['joshua.m.grant@gmail.com']

  spec.summary       = 'An RSpec formatter that makes your test reporting pumpkin-spiced'
  spec.description   = 'A custom RSpec formatter that adds autumn-themed emojis to your test output'
  spec.homepage      = 'https://github.com/hackebrot/rspec-pumpkin-spice'
  spec.license       = 'MIT'

  spec.metadata['homepage_uri'] = spec.homepage
  spec.metadata['source_code_uri'] = 'https://github.com/hackebrot/rspec-pumpkin-spice'

  spec.files = Dir.chdir(File.expand_path(__dir__)) do
    `git ls-files -z`.split("\x0").reject { |f| f.match(%r{^(test|spec|features)/}) }
  end
  spec.bindir        = 'exe'
  spec.executables   = spec.files.grep(%r{^exe/}) { |f| File.basename(f) }
  spec.require_paths = ['lib']

  spec.required_ruby_version = '>= 2.5.0'

  spec.add_dependency 'rspec', '~> 3.0'

  spec.add_development_dependency 'bundler', '~> 2.0'
  spec.add_development_dependency 'rake', '~> 13.0'
end
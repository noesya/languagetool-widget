# frozen_string_literal: true

require_relative "lib/languagetool/widget/version"

Gem::Specification.new do |spec|
  spec.name = "languagetool-widget"
  spec.version = Languagetool::Widget::VERSION
  spec.authors = ["Arnaud Levy", "Sébastien Gaya"]
  spec.email = ["arnaud.levy@noesya.coop"]

  spec.summary = "Integrate the LanguageTool Widget easily."
  spec.description = "Ease your integration of LanguageTool JavaScript widget in a Rails app."
  spec.homepage = "https://github.com/noesya/languagetool-widget"
  spec.license = "MIT"
  spec.required_ruby_version = ">= 3.2.0"

  spec.metadata["homepage_uri"] = spec.homepage
  spec.metadata["source_code_uri"] = spec.homepage
  spec.metadata["rubygems_mfa_required"] = "true"

  # Specify which files should be added to the gem when it is released.
  # The `git ls-files -z` loads the files in the RubyGem that have been added into git.
  gemspec = File.basename(__FILE__)
  spec.files = IO.popen(%w[git ls-files -z], chdir: __dir__, err: IO::NULL) do |ls|
    ls.readlines("\x0", chomp: true).reject do |f|
      (f == gemspec) ||
        f.start_with?(*%w[bin/ Gemfile .gitignore .rubocop.yml])
    end
  end
  spec.bindir = "exe"
  spec.executables = spec.files.grep(%r{\Aexe/}) { |f| File.basename(f) }
  spec.require_paths = ["lib"]

  spec.add_dependency "rails"

  spec.add_development_dependency "open-uri"
  spec.add_development_dependency "rubyzip"

  # For more information and examples about making a new gem, check out our
  # guide at: https://bundler.io/guides/creating_gem.html
end

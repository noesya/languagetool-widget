# frozen_string_literal: true

module Languagetool
  module Generators
    class InstallGenerator < Rails::Generators::Base
      desc "Copy LanguageTool fonts and images to public directory"
      source_root File.expand_path("../../..", __dir__)

      def copy_public_assets
        directory "public/languagetool"
      end
    end
  end
end

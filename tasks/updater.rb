# frozen_string_literal: true

require "open-uri"
require "fileutils"
require "zip"

require_relative "updater/fonts"
require_relative "updater/images"
require_relative "updater/css"
require_relative "updater/js"

class Updater
  include Fonts
  include Images
  include Css
  include Js

  def initialize(url:)
    # https://languagetool.org/standalone/download/languagetool-widget-8.3.4-20231130.zip
    @url = url
    # languagetool-widget-8.3.4-20231130.zip => 8.3.4
    @version = @url.match(/languagetool-widget-(\d+\.\d+\.\d+)-\d+\.zip/)[1]

    @save_to = {
      fonts: "public/languagetool/fonts",
      images: "public/languagetool/images",
      css: "assets/stylesheets/languagetool",
      js: "assets/javascripts"
    }
  end

  def update
    puts "Updating LanguageTool assets to v#{@version}"
    puts "-" * 60

    prepare_directories
    extract_zip_from_url

    begin
      update_assets
      store_version
    ensure
      FileUtils.rm_rf("tmp")
    end
  end

  private

  def prepare_directories
    FileUtils.rm_rf("assets")
    FileUtils.rm_rf("public")
    @save_to.each_value { |dir| FileUtils.mkdir_p(dir) }
  end

  def extract_zip_from_url
    URI.parse(@url).open do |zip_file|
      Zip::File.open(zip_file) do |zip|
        zip.each do |entry|
          dest_path = File.join("tmp", "languagetool-widget", entry.name)
          FileUtils.mkdir_p(File.dirname(dest_path))
          zip.extract(entry, dest_path) unless File.exist?(dest_path)
        end
      end
    end
  end

  def update_assets
    update_font_assets
    update_image_assets
    update_css_assets
    update_js_assets
  end

  # Update version.rb file with VERSION
  def store_version
    path    = "lib/languagetool/widget/version.rb"
    content = File.read(path).sub(/VERSION\s*=\s*"[^"]*"/, "VERSION = \"#{@version}\"")
    File.write(path, content)
  end
end

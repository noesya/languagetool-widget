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
    puts "Updating LanguageTool assets"
    puts " url: #{@url}"
    puts " version: #@version"
    puts '-' * 60

    FileUtils.rm_rf("assets")
    FileUtils.rm_rf("public")
    @save_to.each { |_, v| FileUtils.mkdir_p(v) }

    extract_zip_from_url

    begin
      update_font_assets
      update_image_assets
      update_css_assets
      update_js_assets
      store_version
    ensure
      FileUtils.rm_rf("tmp")
    end
  end

  private

  def extract_zip_from_url
    URI.open(@url) do |zip_file|
      Zip::File.open(zip_file) do |zip|
        zip.each do |entry|
          dest_path = File.join("tmp", "languagetool-widget", entry.name)
          FileUtils.mkdir_p(File.dirname(dest_path))
          zip.extract(entry, dest_path) unless File.exist?(dest_path)
        end
      end
    end
  end

  # Update version.rb file with VERSION
  def store_version
    path    = 'lib/languagetool/widget/version.rb'
    content = File.read(path).sub(/VERSION\s*=\s*["][^"]*["]/, "VERSION = \"#{@version}\"")
    File.open(path, 'w') { |f| f.write(content) }
  end

end

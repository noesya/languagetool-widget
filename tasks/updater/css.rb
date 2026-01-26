# frozen_string_literal: true

class Updater
  module Css
    def update_css_assets
      puts "Updating CSS assets..."
      src_path = File.join("tmp", "languagetool-widget", "styles")
      dest_path = @save_to[:css]
      FileUtils.cp_r(Dir.glob(File.join(src_path, "*.css")), dest_path)

      patch_css_urls(dest_path)
    end

    # Replace `url("../assets/fonts/Source-Sans-Pro-cycrillic-ext-mac.woff2")`
    # with `url("/languagetool/fonts/Source-Sans-Pro-cycrillic-ext-mac.woff2")`
    def patch_css_urls(dest_path)
      Dir.glob(File.join(dest_path, "*.css")).each do |css_file|
        content = File.read(css_file)
        content.gsub!("url(\"../assets/", "url(\"/languagetool/")
        File.write(css_file, content)
      end
    end
  end
end

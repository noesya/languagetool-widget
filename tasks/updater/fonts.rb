# frozen_string_literal: true

class Updater
  module Fonts
    def update_font_assets
      puts "Updating font assets..."
      src_path = File.join("tmp", "languagetool-widget", "assets", "fonts")
      dest_path = @save_to[:fonts]
      FileUtils.cp_r(Dir.glob(File.join(src_path, "*")), dest_path)
    end
  end
end

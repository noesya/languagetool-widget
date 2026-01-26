# frozen_string_literal: true

class Updater
  module Images
    def update_image_assets
      puts "Updating image assets..."
      src_path = File.join("tmp", "languagetool-widget", "assets", "images")
      dest_path = @save_to[:images]
      FileUtils.cp_r(Dir.glob(File.join(src_path, "*")), dest_path)
    end
  end
end

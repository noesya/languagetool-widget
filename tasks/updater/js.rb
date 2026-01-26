# frozen_string_literal: true

class Updater
  module Js
    def update_js_assets
      puts "Updating JS assets..."
      src_path = File.join("tmp", "languagetool-widget")
      dest_path = @save_to[:js]
      FileUtils.cp_r(Dir.glob(File.join(src_path, "*.js")), dest_path)

      patch_js_urls(dest_path)
    end

    # Replace `n.getURL("/assets/images/flags/not_found.svg")`
    # with `n.getURL("../../languagetool/images/flags/not_found.svg")`
    def patch_js_urls(dest_path)
      Dir.glob(File.join(dest_path, "*.js")).each do |js_file|
        content = File.read(js_file)
        content.gsub!("/assets/", "../../languagetool/")
        File.write(js_file, content)
      end
    end
  end
end

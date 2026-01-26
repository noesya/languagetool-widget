# frozen_string_literal: true

module Languagetool
  module Widget
    class Engine < ::Rails::Engine
      initializer "languagetool.widget.assets" do |app|
        %w[javascripts stylesheets].each do |sub|
          app.config.assets.paths << root.join("assets", sub).to_s
        end
      end
    end
  end
end

# frozen_string_literal: true

require "bundler/gem_tasks"
require "rubocop/rake_task"

RuboCop::RakeTask.new

desc "Update LanguageTool assets"
task :update, :url do |_, args|
  require "./tasks/updater"
  Updater.new(url: args[:url]).update
end

task default: :rubocop

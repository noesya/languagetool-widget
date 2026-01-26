# frozen_string_literal: true

require "bundler/gem_tasks"
require "rubocop/rake_task"

RuboCop::RakeTask.new

desc "Update LanguageTool assets"
task :update, :url do |t, args|
  require "./tasks/updater"
  Updater.new(url: args[:url]).update
end

task default: :rubocop

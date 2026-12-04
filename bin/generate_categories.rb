#!/usr/bin/env ruby

# frozen_string_literal: true

require 'date'
require 'yaml'

POSTS_DIR = '_posts'
CATEGORIES_DIR = 'categories'

Dir.foreach(POSTS_DIR) do |post|
  next if ['.', '..', '.DS_Store', '.gitkeep'].include?(post)

  post_yaml = YAML.load_file("#{POSTS_DIR}/#{post}", permitted_classes: [Date, Time])
  unless post_yaml['category'].nil?
    category = post_yaml['category']

    unless File.exist?("#{CATEGORIES_DIR}/#{category.downcase}.html")

      puts("[+] Generating \##{category} page")

      File.open("#{CATEGORIES_DIR}/#{category.downcase}.html", 'w') do |f|
        f.write(
          "---\nlayout: category\nsection-type: category\nhas-comments: true\ntitle: #{category}\n---\n\n## Catégorie\n"
        )
      end
    end
  end
end

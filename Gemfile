source "https://rubygems.org"

ruby file: ".ruby-version"

gem "pg", "~> 1.6"
gem "puma", "~> 8.1"
gem "rails", "~> 8.1.0"
gem "importmap-rails"
gem "propshaft"

gem "caxlsx"
gem "caxlsx_rails"

gem "bootsnap", ">= 1.4.4", require: false

group :development, :test do
  gem "brakeman", require: false
  gem "bundler-audit", require: false
  gem "byebug", platforms: %i[mri windows]
  gem "capybara"
  gem "factory_bot_rails"
  gem "rspec-rails"
  gem "selenium-webdriver"
  gem "shoulda-matchers"
  gem "standard", require: false
  gem "super_diff"
end

group :development do
  gem "letter_opener"
  gem "listen"
  gem "spring"
  gem "spring-watcher-listen"
  gem "web-console"
end

group :production do
  gem "sentry-raven"
end

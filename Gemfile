# frozen_string_literal: true

source 'https://rubygems.org'

ruby '3.3.1'
gem 'aasm', '~> 5.5', '>= 5.5.2'
gem 'bootsnap', require: false
gem 'dotenv-rails', '~> 2.8', '>= 2.8.1'
gem 'jbuilder', '~> 2.14', '>= 2.14.1'
gem 'pg', '~> 1.5', '>= 1.5.4'
gem 'puma', '>= 5.0'
gem 'rails', '~> 7.1.3', '>= 7.1.3.2'
gem 'redis', '~> 5.2'
gem 'sidekiq', '~> 7.2', '>= 7.2.4'
gem 'sidekiq-scheduler', '~> 6.0', '>= 6.0.1'

gem 'guard'
gem 'guard-livereload', require: false

group :development, :test do
  gem 'debug', '~> 1.11', '>= 1.11.1'
  gem 'factory_bot_rails', '~> 6.5', '>= 6.5.1'
  gem 'faker', '~> 3.5', '>= 3.5.3'
  gem 'listen', '~> 3.10'
  gem 'rspec-rails', '~> 7.1', '>= 7.1.1'
  gem 'rubocop', '~> 1.82', '>= 1.82.1', require: false
  gem 'rubocop-factory_bot', '~> 2.28'
  gem 'rubocop-rails', '~> 2.34', '>= 2.34.3', require: false
  gem 'rubocop-rspec', '~> 3.9', require: false
  gem 'rubocop-rspec_rails', '~> 2.32'
end

group :development do
  gem 'pry', '~> 0.14.1'
  gem 'spring'
  gem 'spring-watcher-listen', '~> 2.0', '>= 2.0.1'
  gem 'web-console', '~> 4.2'
end

group :test do
  gem 'database_cleaner', '~> 2.1'
  gem 'rspec-json_expectations', '~> 2.2'
  gem 'shoulda-matchers', '~> 7.0', '>= 7.0.1'
  gem 'simplecov', '~> 0.22', require: false
end

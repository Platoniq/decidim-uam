# frozen_string_literal: true

source "https://rubygems.org"

ruby RUBY_VERSION

DECIDIM_VERSION = "~> 0.32.3"

gem "decidim", DECIDIM_VERSION
gem "decidim-ai", DECIDIM_VERSION
gem "decidim-collaborative_texts", DECIDIM_VERSION
# gem "decidim-conferences", DECIDIM_VERSION
# gem "decidim-demographics", DECIDIM_VERSION
gem "decidim-design", DECIDIM_VERSION
gem "decidim-elections", DECIDIM_VERSION
# gem "decidim-initiatives", DECIDIM_VERSION
gem "decidim-templates", DECIDIM_VERSION

# 0.15.x (Decidim 0.32) is not on RubyGems yet; drop the _awesome_config override once decidim-ice/decidim-module-decidim_awesome#685 is released
gem "decidim-decidim_awesome", git: "https://github.com/decidim-ice/decidim-module-decidim_awesome", ref: "b54294b"
gem "decidim-term_customizer", git: "https://github.com/openpoke/decidim-module-term_customizer", branch: "main"

gem "bootsnap", "~> 1.3"

gem "puma", ">= 6.3.1"
gem "rack-attack", "~> 6.7"

gem "omniauth-saml", "~> 2.2"

group :development, :test do
  gem "byebug", "~> 11.0", platform: :mri

  gem "brakeman", "~> 7.0"
  gem "decidim-dev", DECIDIM_VERSION
  gem "net-imap", "~> 0.5.0"
  gem "net-pop", "~> 0.1.1"
end

group :development do
  gem "letter_opener_web", "~> 2.0"
  gem "listen", "~> 3.1"
  gem "web-console", "~> 4.2"

  gem "capistrano", "~> 3.19"
  gem "capistrano-bundler"
  gem "capistrano-nvm"
  gem "capistrano-passenger"
  gem "capistrano-rails"
  gem "capistrano-rails-console"
  gem "capistrano-rbenv"
  gem "capistrano-sidekiq"
end

group :production do
  gem "appsignal"
  gem "dotenv-rails"
  gem "sidekiq", "~> 7.0"
  gem "whenever", require: false
end

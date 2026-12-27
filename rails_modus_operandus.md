# Create a new Rails application
rails new depot --css tailwind
bin/rails generate scaffold Product title:string description:text image:attachment price:decimal
# Use once per database to activate Active Storage
bin/rails active_storage:install
bin/rails db:migrate
bin/rails db:seed

# Show Rails'application environment
bin/rails about
# Access sqlite3 CLI tool
bin/rails dbconsole
# be extra careful when rolling back the database ! add :primary when using multiple DB (using second DB when activating Solid Cache)
bin/rails db:rollback{:primary/:cache}
# Display currently applied migration's method to check out DB status (useful after a rollback)
bin/rails db:migrate:status

# Use once per project
bundle add hotwire-spark --group development

bin/rails test:models  # unit test all models
bin/rails db:test:prepare  # load all the fixture data into the test's database
bin/rails test:controllers

# Turn on caching on development environment
bin/rails dev:cache
# Create cache tables (when using Solid Cache in stead of `memory_store`)
bin/rails db:prepare

# Execute all tests except system-related ones (controllers, models, channels, helpers, mailers, job, integration test)
bin/rails test
bin/rails test:all

# Download and run ruby-advisory-db to scan for known vulnerabilities in the project's gems
bin/bundler-audit

# Fix properly all indentation-based errors scanned by the Herb linter:
bundle add herb --group development,test
bundle exec herb lint --only source-indentation --fix app/views

# Rebuild preprocessor classes (require Puma reboot)
bin/rails tailwindcss:build
# frozen_string_literal: true

require_relative "lib/slack_pr_notifier/version"

Gem::Specification.new do |spec|
  spec.name = "slack_pr_notifier"
  spec.version = SlackPrNotifier::VERSION
  spec.authors = ["keegankb"]
  spec.email = ["keegankwirant@rocketreferrals.com"]

  spec.summary = "Coordinate PR discussions and events in a Slack channel."
  #spec.description = "TODO: Write a longer description or delete this line."
  spec.homepage = "https://github.com/keegankb93/slack_pr_notifier"
  spec.license = "MIT"
  spec.required_ruby_version = ">= 4.0.0"
  # spec.metadata["allowed_push_host"] = "TODO: Set to your gem server 'https://example.com'"
  spec.metadata["homepage_uri"] = spec.homepage
  spec.metadata["source_code_uri"] = "https://github.com/keegankb93/slack_pr_notifier"
  spec.metadata["changelog_uri"] = "https://github.com/keegankb93/slack_pr_notifier/blob/main/CHANGELOG.md"

  # Specify which files should be added to the gem when it is released.
  # The `git ls-files -z` loads the files in the RubyGem that have been added into git.
  gemspec = File.basename(__FILE__)
  spec.files = IO.popen(%w[git ls-files -z], chdir: __dir__, err: IO::NULL) do |ls|
    ls.readlines("\x0", chomp: true).reject do |f|
      (f == gemspec) ||
        f.start_with?(*%w[bin/ Gemfile .gitignore test/ .github/ .rubocop.yml])
    end
  end
  spec.bindir = "exe"
  spec.executables = spec.files.grep(%r{\Aexe/}) { |f| File.basename(f) }
  spec.require_paths = ["lib"]

  # Uncomment to register a new dependency of your gem
  spec.add_dependency "slack-ruby-client"

  spec.add_development_dependency "dotenv"

  # For more information and examples about making a new gem, check out our
  # guide at: https://bundler.io/guides/creating_gem.html
end

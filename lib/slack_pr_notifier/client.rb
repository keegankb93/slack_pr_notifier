# frozen_string_literal: true

require "slack-ruby-client"

module SlackPrNotifier
  class Client
    IGNORED_ERRORS = %w[already_in_channel cant_invite_self user_is_bot].freeze

    attr_reader :client

    def initialize
      @client = Slack::Web::Client.new(token: ENV["SLACK_BOT_TOKEN"])
    end

    def create_private_channel(name:)
      client.conversations_create(name:, is_private: true)
    end

    def invite(channel_id:, users:)
      return if users.empty?

      client.conversations_invite(channel: channel_id, users: Array(users).join(","))
    rescue Slack::Web::Api::Errors::SlackError => e
      raise unless IGNORED_ERRORS.include?(e.message)
    end
  end
end

# frozen_string_literal: true

require 'rspec/core/formatters/progress_formatter'

module RSpecPumpkinSpice
  class Formatter < RSpec::Core::Formatters::ProgressFormatter
    RSpec::Core::Formatters.register self,
                                      :example_passed,
                                      :example_pending,
                                      :example_failed,
                                      :dump_summary

    def initialize(output)
      super
      @emoji_mode = true
    end

    def example_passed(notification)
      if @emoji_mode
        output.print success_emoji
      else
        super
      end
    end

    def example_failed(notification)
      if @emoji_mode
        output.print failure_emoji
      else
        super
      end
    end

    def example_pending(notification)
      if @emoji_mode
        output.print pending_emoji
      else
        super
      end
    end

    def dump_summary(notification)
      output.puts
      output.puts
      
      if @emoji_mode
        output.puts pumpkin_spice_summary(notification)
      else
        super
      end
    end

    private

    def success_emoji
      "🎃"
    end

    def failure_emoji
      "❄️"
    end

    def pending_emoji
      "☕"
    end

    def pumpkin_spice_summary(notification)
      summary = []
      
      summary << "🍂 Finished in #{format_duration(notification.duration)} 🍂"
      summary << "🍁 #{pluralize(notification.example_count, 'example')}, #{pluralize(notification.failure_count, 'failure')}"
      
      if notification.pending_count > 0
        summary[-1] += ", #{pluralize(notification.pending_count, 'pending')}"
      end
      
      summary[-1] += " 🍁"
      
      if notification.failure_count == 0
        summary << "✨ All tests passed! Enjoy your pumpkin spice! ☕✨"
      elsif notification.failure_count == notification.example_count
        summary << "❄️ Winter came early - all tests failed! ❄️"
      else
        summary << "🥧 Some tests need more pumpkin spice! 🥧"
      end
      
      summary.join("\n")
    end

    def pluralize(count, singular)
      "#{count} #{singular}#{'s' unless count == 1}"
    end

    def format_duration(duration)
      if duration < 1
        "%.4f seconds" % duration
      elsif duration < 60
        "%.2f seconds" % duration
      else
        minutes = (duration / 60).to_i
        seconds = duration % 60
        "#{pluralize(minutes, 'minute')} and %.2f seconds" % seconds
      end
    end
  end

  class VerboseFormatter < RSpec::Core::Formatters::DocumentationFormatter
    RSpec::Core::Formatters.register self,
                                      :example_passed,
                                      :example_pending,
                                      :example_failed,
                                      :dump_summary

    def initialize(output)
      super
      @emoji_mode = true
    end

    def passed_output(example)
      if @emoji_mode
        "#{current_indentation}#{example.description.strip} 🎃 PASSED 🎃"
      else
        super
      end
    end

    def pending_output(example, _message)
      if @emoji_mode
        "#{current_indentation}#{example.description.strip} ☕ SKIPPED ☕"
      else
        super
      end
    end

    def failure_output(example)
      if @emoji_mode
        "#{current_indentation}#{example.description.strip} ❄️ FAILED ❄️"
      else
        super
      end
    end

    def dump_summary(notification)
      output.puts
      
      if @emoji_mode
        output.puts pumpkin_spice_summary(notification)
      else
        super
      end
    end

    private

    def pumpkin_spice_summary(notification)
      summary = []
      
      summary << "🍂 Finished in #{format_duration(notification.duration)} 🍂"
      summary << "🍁 #{pluralize(notification.example_count, 'example')}, #{pluralize(notification.failure_count, 'failure')}"
      
      if notification.pending_count > 0
        summary[-1] += ", #{pluralize(notification.pending_count, 'pending')}"
      end
      
      summary[-1] += " 🍁"
      
      if notification.failure_count == 0
        summary << "✨ All tests passed! Enjoy your pumpkin spice! ☕✨"
      elsif notification.failure_count == notification.example_count
        summary << "❄️ Winter came early - all tests failed! ❄️"
      else
        summary << "🥧 Some tests need more pumpkin spice! 🥧"
      end
      
      summary.join("\n")
    end

    def pluralize(count, singular)
      "#{count} #{singular}#{'s' unless count == 1}"
    end

    def format_duration(duration)
      if duration < 1
        "%.4f seconds" % duration
      elsif duration < 60
        "%.2f seconds" % duration
      else
        minutes = (duration / 60).to_i
        seconds = duration % 60
        "#{pluralize(minutes, 'minute')} and %.2f seconds" % seconds
      end
    end
  end
end
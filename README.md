# RSpec Pumpkin Spice 🎃

An RSpec custom formatter that makes your test reporting pumpkin-spice flavored! This gem adds autumn-themed emojis to your test output, making your testing experience more festive.

## Installation

Add this line to your application's Gemfile:

```ruby
gem 'rspec-pumpkin-spice'
```

And then execute:

```bash
$ bundle install
```

Or install it yourself as:

```bash
$ gem install rspec-pumpkin-spice
```

## Usage

### Command Line

Use the pumpkin spice formatter directly from the command line:

#### Progress formatter (dots style):
```bash
rspec --format RSpecPumpkinSpice::Formatter
```

#### Documentation formatter (verbose style):
```bash
rspec --format RSpecPumpkinSpice::VerboseFormatter
```

### Configuration File

Add to your `.rspec` file:

```
--format RSpecPumpkinSpice::Formatter
```

Or for verbose output:

```
--format RSpecPumpkinSpice::VerboseFormatter
```

### RSpec Configuration

Configure in your `spec_helper.rb` or `rails_helper.rb`:

```ruby
RSpec.configure do |config|
  config.formatter = 'RSpecPumpkinSpice::Formatter'
  # or for verbose output:
  # config.formatter = 'RSpecPumpkinSpice::VerboseFormatter'
end
```

## Emoji Mappings

The formatter uses the following autumn-themed emojis:

- **Passed tests**: 🎃 (Jack-o'-lantern)
- **Failed tests**: ❄️ (Snowflake - winter is coming!)
- **Pending tests**: ☕ (Coffee - pumpkin spice latte)

### Summary Messages

- **All tests pass**: "✨ All tests passed! Enjoy your pumpkin spice! ☕✨"
- **All tests fail**: "❄️ Winter came early - all tests failed! ❄️"
- **Mixed results**: "🥧 Some tests need more pumpkin spice! 🥧"

## Example Output

### Progress Formatter
```
Running tests...
🎃🎃🎃❄️☕🎃🎃

🍂 Finished in 0.0234 seconds 🍂
🍁 7 examples, 1 failure, 1 pending 🍁
🥧 Some tests need more pumpkin spice! 🥧
```

### Verbose Formatter
```
UserAuthentication
  when valid credentials
    logs in successfully 🎃 PASSED 🎃
    returns auth token 🎃 PASSED 🎃
  when invalid credentials
    rejects login ❄️ FAILED ❄️
  when account is locked
    shows lock message ☕ SKIPPED ☕

🍂 Finished in 0.0234 seconds 🍂
🍁 4 examples, 1 failure, 1 pending 🍁
🥧 Some tests need more pumpkin spice! 🥧
```

## Development

After checking out the repo, run `bundle install` to install dependencies. Then, run `rspec` to run the tests.

## Contributing

Bug reports and pull requests are welcome on GitHub at https://github.com/hackebrot/rspec-pumpkin-spice.

## License

The gem is available as open source under the terms of the [MIT License](https://opensource.org/licenses/MIT).

## Credits

Inspired by the original [pytest-pumpkin-spice](https://github.com/hackebrot/pytest-pumpkin-spice) plugin for Python/pytest.
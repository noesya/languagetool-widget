# LanguageTool::Widget

[![Gem Version](https://badge.fury.io/rb/languagetool-widget.svg)](https://badge.fury.io/rb/languagetool-widget)

Integrate the LanguageTool Widget easily in your Rails application.

The version matches the widget's own version.

https://languagetool.org/standalone/download/

## Installation

Install the gem and add to the application's Gemfile by executing:

```bash
bundle add languagetool-widget
```

Copy the fonts and images in your public directory by executing:


```bash
rails generate languagetool:install
```

## Usage

In a Rails application, add the JavaScript and CSS.

Example in a SASS file
```SASS
@import "languagetool/fonts"
@import "languagetool/styles"
```

Example with Sprockets
```JS
//= require languagetool
```

## Development

After checking out the repo, run `bin/setup` to install dependencies. You can also run `bin/console` for an interactive prompt that will allow you to experiment.

To install this gem onto your local machine, run `bundle exec rake install`. To release a new version, update the version number in `version.rb`, and then run `bundle exec rake release`, which will create a git tag for the version, push git commits and the created tag, and push the `.gem` file to [rubygems.org](https://rubygems.org).

## Update

To update the assets, use the command `rake "update[URL]"`

```
rake "update[https://languagetool.org/standalone/download/languagetool-widget-8.3.4-20231130.zip]"
```

## Contributing

Bug reports and pull requests are welcome on GitHub at https://github.com/noesya/languagetool-widget. This project is intended to be a safe, welcoming space for collaboration, and contributors are expected to adhere to the [code of conduct](https://github.com/noesya/languagetool-widget/blob/main/CODE_OF_CONDUCT.md).

## License

The gem is available as open source under the terms of the [MIT License](https://opensource.org/licenses/MIT).

## Code of Conduct

Everyone interacting in the LanguageTool::Widget project's codebases, issue trackers, chat rooms and mailing lists is expected to follow the [code of conduct](https://github.com/noesya/languagetool-widget/blob/main/CODE_OF_CONDUCT.md).

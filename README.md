# LanguageTool::Widget

Integrate the LanguageTool Widget easily.

The version matches the widget's own version.

https://languagetool.org/standalone/download/

## Installation

Install the gem and add to the application's Gemfile by executing:

```bash
bundle add languagetool-widget
```

If bundler is not being used to manage dependencies, install the gem by executing:

```bash
gem install languagetool-widget
```

## Usage

In a Rails application, add the JavaScript and CSS.

Example in a SASS file
```SASS
@import 'languagetool'
```

Example with Sprockets
```JS
//= require languagetool/languagetool
```

## Development

After checking out the repo, run `bin/setup` to install dependencies. You can also run `bin/console` for an interactive prompt that will allow you to experiment.

To install this gem onto your local machine, run `bundle exec rake install`. To release a new version, update the version number in `version.rb`, and then run `bundle exec rake release`, which will create a git tag for the version, push git commits and the created tag, and push the `.gem` file to [rubygems.org](https://rubygems.org).

## Update

To update the assets : 
1. copy the `fonts` in `fonts`
2. copy the `images` in `images`
3. copy the `languagetool.js` file in `javascripts/languagetool.js`
4. copy the `styles/style.css` to `stylesheets/languagetool.css' 
5. copy the `styles/fonts.css` to `stylesheets/languagetool-fonts.css'

## Contributing

Bug reports and pull requests are welcome on GitHub at https://github.com/[USERNAME]/LanguageTool-widget. This project is intended to be a safe, welcoming space for collaboration, and contributors are expected to adhere to the [code of conduct](https://github.com/[USERNAME]/LanguageTool-widget/blob/main/CODE_OF_CONDUCT.md).

## License

The gem is available as open source under the terms of the [MIT License](https://opensource.org/licenses/MIT).

## Code of Conduct

Everyone interacting in the LanguageTool::Widget project's codebases, issue trackers, chat rooms and mailing lists is expected to follow the [code of conduct](https://github.com/[USERNAME]/LanguageTool-widget/blob/main/CODE_OF_CONDUCT.md).

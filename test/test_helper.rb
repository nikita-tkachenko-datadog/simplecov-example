require 'simplecov'
require 'simplecov-json'  # ✅ add this

SimpleCov.formatters = [
  SimpleCov::Formatter::HTMLFormatter,
  SimpleCov::Formatter::JSONFormatter
]

SimpleCov.start do
  track_files '**/*.rb'
  add_filter '/test/'
end

require 'minitest/autorun'


class LiteralsController < ApplicationController
  def index
    @symbol_array = %i[apple banana cherry]  # same as [:apple, :banana, :cherry]
    @string_array = %w[dog cat rabbit]       # same as ["dog", "cat", "rabbit"]
    @double_quote_string = %Q(This is "quoted" and interpolated: #{2 + 2}) # allows interpolation
    @single_quote_string = %q(This is 'quoted' and not interpolated: #{2 + 2}) # no interpolation
    @regex = %r{\A[a-z]+\z}i # same as /\A[a-z]+\z/i

    render plain: <<~TEXT
      Symbol Array: #{@symbol_array.inspect}
      String Array: #{@string_array.inspect}
      Double-Quoted String: #{@double_quote_string}
      Single-Quoted String: #{@single_quote_string}
      Regexp Match Test (abc): #{@regex.match?("abc")}
      Regexp Match Test (ABC): #{@regex.match?("ABC")}
      Regexp Match Test (123): #{@regex.match?("123")}
    TEXT
  end
end

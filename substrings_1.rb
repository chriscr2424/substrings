def substrings(string,dictionary)
  string_array = string.downcase.split

  string_array.reduce(Hash.new(0)) do |accum,word|
    dictionary.each do |dictionary_string|
      if word.include?(dictionary_string)
        accum[dictionary_string] += 1 
      end
    end
    accum
  end
end


library = ["below","down","go","going","horn","how","howdy","it","i","low","own","part","partner","sit"]
p substrings("below",library)
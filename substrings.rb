dictionary = ["below","down","go","going","horn","how","howdy","it","i","low","own","part","partner","sit"]
text = "below"

def substrings(word, dictionary)
  normalized = word.downcase
  results = {}

  dictionary.each do |entry|
    key = entry.downcase
    count = 0
    index = 0

    loop do
      found = normalized.index(key, index)
      break unless found
      count += 1
      index = found + 1
    end

    results[key] = count if count > 0
  end

  results
end
puts substrings(text, dictionary)

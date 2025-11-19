def caesar_cipher(text, shift)
  shift = shift % 26
  result = "".dup

  text.each_byte do |byte|
    if byte.between?(65, 90)
      base = 65
      new_byte = ((byte - base + shift) % 26) + base
      result << new_byte.chr
    elsif byte.between?(97, 122)
      base = 97
      new_byte = ((byte - base + shift) % 26) + base
      result << new_byte.chr
    else
      result << byte.chr
    end
  end

  result
end

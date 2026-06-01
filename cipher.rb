def caesar_cipher(str, key)
  def number?(ordinal)
    ordinal.between?(48, 57)
  end

  def upper?(ordinal)
    ordinal.between?(65, 90)
  end

  def lower?(ordinal)
    ordinal.between?(97, 122)
  end

  def caesar_shift(ordinal, n, min, max)
    n.times do
      ordinal += 1
      ordinal = min if ordinal > max
    end
    ordinal
  end

  to_ord = str.each_char.map(&:ord)

  shifted = to_ord.map do |ordinal|
    if number?(ordinal)
      caesar_shift(ordinal, key, 48, 57)
    elsif upper?(ordinal)
      caesar_shift(ordinal, key, 65, 90)
    elsif lower?(ordinal)
      caesar_shift(ordinal, key, 97, 122)
    else
      ordinal
    end
  end

  shifted.map(&:chr).join
end

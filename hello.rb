memory = Array.new(4096, 0)
display = [Array.new(64, 0), Array.new(32, 0)]
# program counter
pc = nil
# index register
i = Array.new(16, 0)
address_stack = Array.new(16) { Array.new(2, 0) }

# 11111111
delay_timer = 255
sound_timer = 255

registers_variables = Hash.new { |hash, key| hash["V#{key.to_s(16).upcase}"] = Array.new(8, 0) }


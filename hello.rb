require "logger"
logger = Logger.new(STDOUT)

# Rom reading
puts "One rom name only, please." if ARGV.count > 1
rom_name = ARGV[0]


logger.info("ROM LOADING")
rom_file = File.open(rom_name) do |rom|
  rom.each_line do |line|
    p line
  end
end
logger.info("ROM LOADED SUCCESFULLY!")

# ROMs in chip8 modify at runtime
# rom_file.close


# Other stuff
require 'ruby2d'
BYTE = 8
BIT = 2
INSTRUCTION_SIZE = 2 * BYTE

MEMORY = Array.new(4096, 0)
DISPLAY = [Array.new(64, 0), Array.new(32, 0)]
# program counter
PROGRAM_COUNTER = 0
# index register
INDEX_REGISTER = Array.new(16, 0)
ADDRESS_STACK = Array.new(16) { Array.new(2, 0) }

# 11111111
DELAY_TIMER = 255
SOUND_TIMER = 255

REGISTERS_VARIABLES = Hash.new { |hash, key| hash["V#{key.to_s(16).upcase}"] = Array.new(8, 0) }
INTERPRETER = MEMORY[("000".to_i(16))..("1FF".to_i(16))]

font = [
  0xF0, 0x90, 0x90, 0x90, 0xF0, # 0
  0x20, 0x60, 0x20, 0x20, 0x70, # 1
  0xF0, 0x10, 0xF0, 0x80, 0xF0, # 2
  0xF0, 0x10, 0xF0, 0x10, 0xF0, # 3
  0x90, 0x90, 0xF0, 0x10, 0x10, # 4
  0xF0, 0x80, 0xF0, 0x10, 0xF0, # 5
  0xF0, 0x80, 0xF0, 0x90, 0xF0, # 6
  0xF0, 0x10, 0x20, 0x40, 0x40, # 7
  0xF0, 0x90, 0xF0, 0x90, 0xF0, # 8
  0xF0, 0x90, 0xF0, 0x10, 0xF0, # 9
  0xF0, 0x90, 0xF0, 0x90, 0x90, # A
  0xE0, 0x90, 0xE0, 0x90, 0xE0, # B
  0xF0, 0x80, 0x80, 0x80, 0xF0, # C
  0xE0, 0x90, 0x90, 0x90, 0xE0, # D
  0xF0, 0x80, 0xF0, 0x80, 0xF0, # E
  0xF0, 0x80, 0xF0, 0x80, 0x80  # F
]

# KEYPAD
keypad = {
"01": ["1"],
"02": ["2"],
"03": ["3"],
"04": ["4"],
"10": ["Q"],
"11": ["W"],
"12": ["E"],
"13": ["R"],
"1E": ["A"],
"1F": ["S"],
"20": ["D"],
"21": ["F"],
"56": ["Z"],
"2C": ["X"],
"2D": ["C"],
"2E": ["V"]
}

# INSTRUCTIONS
#
# DXYN
def display
end

# 1NNN
def jump
end

# 6XNN
def set_register_vx
end

# 7XNN
def add_value_to_register_vx
end

# ANNN
def set_index_register_i
end

# 00E0
def clear_screen
end


# Return 16 bit instruction
def fetch_instruction_from_memory
  instruction_range = PROGRAM_COUNTER..PROGRAM_COUNTER + INSTRUCTION_SIZE
  cur_instruction = MEMORY[instruction_range]
  PROGRAM_COUNTER += INSTRUCTION_SIZE
  full_instruction = cur_instruction.flatten

  return full_instruction
end

# Decode 16 bit instruction
def decode_instruction(instruction:)
  nibbles = instruction.lines(chomp: true)
  category = nibbles[0]
  # LOOKUP FOR REGISTRY VALUES
  # VX
  x = nibbles[1]
  # VY
  y = nibbles[2]

  # IMMIDEATE VALUES
  # 4-bit number
  n = nibbles[3]
  # 8-bit number
  nn = nibbles[2..3]
  # 12-bit memory address
  nnn = nibbles[1..3]

  nibbles[1..].each do |nibble|
    # opcode = case category
    #          when
    #            #do something
    #          else
    #            # do whatever
    #          end
  end
end

# CONFIG
set viewport_width: 64, viewport_height: 32, pixel_scale: true, close_on_esc: true
beep = Audio.new('beep.mp3')

# HELPERS
def to_hex(number)
  format('0x%02X', number)
end

# MAIN
tick = 0
update do
  cur_instruction = fetch_instruction_from_memory
  decoded_instruction = decode_instruction(cur_instruction)
  execute_the_instruction(decoded_instruction)

  beep.play() if sound_timer > 0


  tick += 1
  sound_timer -= 1
  delay_timer -= 1
end

show


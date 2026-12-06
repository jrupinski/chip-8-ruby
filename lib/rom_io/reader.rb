require "logger"
logger = Logger.new(STDOUT)

puts "One rom name only, please." if ARGV.count > 1
rom_name = ARGV[0]

logger.info("ROM LOADING")
rom_file = File.open(rom_name) do |rom|
  rom.each_line do |line|
    p line
  end
end
logger.info("ROM LOADED SUCCESFULLY!")

# ROMs in chip8 modify at runtime; so don't close the file


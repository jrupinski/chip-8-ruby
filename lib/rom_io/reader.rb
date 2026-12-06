require "logger"
LOGGER = Logger.new(STDOUT)

module RomIO
  class Reader
    def self.open_rom(rom:)
      LOGGER.fatal { "Error reading the ROM." } && Kernel.exit if (!rom.is_a?(String) || rom.empty?)

      LOGGER.info("ROM LOADING")
      rom_file = File.open(rom) do |r|
        r.each_line do |line|
          p line
        end
      end
      LOGGER.info("ROM LOADED SUCCESFULLY!")
      # ROMs in chip8 modify at runtime; so don't close the file

      rom_file
    end
  end
end

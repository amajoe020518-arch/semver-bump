def bump_version(version, part)
  parts = version.split(".").map(&:to_i)
  raise ArgumentError, "Invalid semver" unless parts.length == 3

  case part
  when "major" then "#{parts[0] + 1}.0.0"
  when "minor" then "#{parts[0]}.#{parts[1] + 1}.0"
  when "patch" then "#{parts[0]}.#{parts[1]}.#{parts[2] + 1}"
  else raise ArgumentError, "unknown bump part: #{part}"
  end
end

puts bump_version(ARGV[0], ARGV[1] if __FILE__ == $PROGRAM_NAME

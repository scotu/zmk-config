require 'yaml'

matrix = YAML.safe_load(File.read('build.yaml'))
expected = %w[corneish_zen_v2_left corneish_zen_v2_right]
rows = matrix.is_a?(Hash) && matrix['include']
unless rows.is_a?(Array) && rows.all? { |row| row.is_a?(Hash) } &&
       rows.map { |row| row['board'].to_s }.sort == expected &&
       !matrix.key?('board') && !matrix.key?('shield')
  abort "build.yaml: expect exactly one include entry per board: #{expected.join(', ')}. Rerun sh scripts/check-pr.sh"
end
puts "Both Corne-ish Zen v2 targets present"

# Command-line demo for ARA 5812 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara5812"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara5812.summary(lang)
puts Ara5812::FUNC[lang]
puts Ara5812.privacy_note(lang)
puts
puts "== Ideas =="
Ara5812::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara5812.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Sky notes =="
Ara5812.sky_notes(lang).each { |note| puts "* #{note}" }
puts
puts "Moon illumination at 7.4 days: #{Ara5812.moon_illumination(7.4)}%"
puts "Magnification 1200mm/25mm: #{Ara5812.magnification(1200.0, 25.0)}x"
puts "Exit pupil 200mm at 48x: #{Ara5812.exit_pupil(200.0, 48.0)}mm"
puts "Rule of 500 at 24mm: #{Ara5812.exposure_seconds(24.0)}s"
puts "Bortle 4: #{Ara5812.bortle_label(4, lang)}"
tasks = [Ara5812::Task.new("targets", true), Ara5812::Task.new("gear")]
records = [Ara5812::Record.new("Orion", 1, true), Ara5812::Record.new("Crux", 1)]
moments = [Ara5812::Moment.new("21:00", "start"), Ara5812::Moment.new("23:30", "milky way")]
puts "Tasks: #{Ara5812.tasks_done(tasks)}/#{tasks.size}"
puts "Records checked: #{Ara5812.checked_count(records)}/#{records.size}"
puts Ara5812.retrospective(moments, lang)

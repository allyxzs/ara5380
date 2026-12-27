# Command-line demo for ARA 5380 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara5380"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara5380.summary(lang)
puts Ara5380.privacy_note(lang)
puts
puts "== Ideas =="
Ara5380::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara5380.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara5380.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara5380.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara5380::Task.new("venue", true), Ara5380::Task.new("cake")]
guests = [Ara5380::Guest.new("Ana", 1, true), Ara5380::Guest.new("Bob", 1)]
moments = [Ara5380::Moment.new("19:00", "arrival"), Ara5380::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara5380.tasks_done(tasks)}/#{tasks.size} (#{Ara5380.progress(Ara5380.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara5380.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara5380.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara5380.budget_share(195.5, guests.size)}"
puts Ara5380.retrospective(moments, lang)
puts Ara5380.welcome("Allyson", lang)

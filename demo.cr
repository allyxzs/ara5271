# Command-line demo for ARA 5271 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara5271"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara5271.summary(lang)
puts Ara5271.privacy_note(lang)
puts
puts "== Ideas =="
Ara5271::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara5271.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara5271.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara5271.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara5271::Task.new("venue", true), Ara5271::Task.new("cake")]
guests = [Ara5271::Guest.new("Ana", 1, true), Ara5271::Guest.new("Bob", 1)]
moments = [Ara5271::Moment.new("19:00", "arrival"), Ara5271::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara5271.tasks_done(tasks)}/#{tasks.size} (#{Ara5271.progress(Ara5271.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara5271.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara5271.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara5271.budget_share(195.5, guests.size)}"
puts Ara5271.retrospective(moments, lang)
puts Ara5271.welcome("Allyson", lang)

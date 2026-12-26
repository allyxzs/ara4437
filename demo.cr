# Command-line demo for ARA 4437 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara4437"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara4437.summary(lang)
puts Ara4437.privacy_note(lang)
puts
puts "== Ideas =="
Ara4437::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara4437.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara4437.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara4437.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara4437::Task.new("venue", true), Ara4437::Task.new("cake")]
guests = [Ara4437::Guest.new("Ana", 1, true), Ara4437::Guest.new("Bob", 1)]
moments = [Ara4437::Moment.new("19:00", "arrival"), Ara4437::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara4437.tasks_done(tasks)}/#{tasks.size} (#{Ara4437.progress(Ara4437.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara4437.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara4437.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara4437.budget_share(195.5, guests.size)}"
puts Ara4437.retrospective(moments, lang)
puts Ara4437.welcome("Allyson", lang)

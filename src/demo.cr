# Command-line demo for ARA 4113 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara4113"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara4113.summary(lang)
puts Ara4113.privacy_note(lang)
puts
puts "== Ideas =="
Ara4113::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara4113.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara4113.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara4113.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara4113::Task.new("venue", true), Ara4113::Task.new("cake")]
guests = [Ara4113::Guest.new("Ana", 1, true), Ara4113::Guest.new("Bob", 1)]
moments = [Ara4113::Moment.new("19:00", "arrival"), Ara4113::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara4113.tasks_done(tasks)}/#{tasks.size} (#{Ara4113.progress(Ara4113.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara4113.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara4113.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara4113.budget_share(195.5, guests.size)}"
puts Ara4113.retrospective(moments, lang)
puts Ara4113.welcome("Allyson", lang)

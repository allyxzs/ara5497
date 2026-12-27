# Command-line demo for ARA 5497 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara5497"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara5497.summary(lang)
puts Ara5497.privacy_note(lang)
puts
puts "== Ideas =="
Ara5497::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara5497.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara5497.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara5497.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara5497::Task.new("venue", true), Ara5497::Task.new("cake")]
guests = [Ara5497::Guest.new("Ana", 1, true), Ara5497::Guest.new("Bob", 1)]
moments = [Ara5497::Moment.new("19:00", "arrival"), Ara5497::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara5497.tasks_done(tasks)}/#{tasks.size} (#{Ara5497.progress(Ara5497.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara5497.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara5497.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara5497.budget_share(195.5, guests.size)}"
puts Ara5497.retrospective(moments, lang)
puts Ara5497.welcome("Allyson", lang)

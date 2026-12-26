# Command-line demo for ARA 4340 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara4340"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara4340.summary(lang)
puts Ara4340.privacy_note(lang)
puts
puts "== Ideas =="
Ara4340::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara4340.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara4340.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara4340.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara4340::Task.new("venue", true), Ara4340::Task.new("cake")]
guests = [Ara4340::Guest.new("Ana", 1, true), Ara4340::Guest.new("Bob", 1)]
moments = [Ara4340::Moment.new("19:00", "arrival"), Ara4340::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara4340.tasks_done(tasks)}/#{tasks.size} (#{Ara4340.progress(Ara4340.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara4340.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara4340.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara4340.budget_share(195.5, guests.size)}"
puts Ara4340.retrospective(moments, lang)
puts Ara4340.welcome("Allyson", lang)

# Command-line demo for ARA 5618 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara5618"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara5618.summary(lang)
puts Ara5618.privacy_note(lang)
puts
puts "== Ideas =="
Ara5618::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara5618.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara5618.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara5618.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara5618::Task.new("venue", true), Ara5618::Task.new("cake")]
guests = [Ara5618::Guest.new("Ana", 1, true), Ara5618::Guest.new("Bob", 1)]
moments = [Ara5618::Moment.new("19:00", "arrival"), Ara5618::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara5618.tasks_done(tasks)}/#{tasks.size} (#{Ara5618.progress(Ara5618.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara5618.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara5618.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara5618.budget_share(195.5, guests.size)}"
puts Ara5618.retrospective(moments, lang)
puts Ara5618.welcome("Allyson", lang)

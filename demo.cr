# Command-line demo for ARA 5447 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara5447"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara5447.summary(lang)
puts Ara5447.privacy_note(lang)
puts
puts "== Ideas =="
Ara5447::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara5447.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara5447.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara5447.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara5447::Task.new("venue", true), Ara5447::Task.new("cake")]
guests = [Ara5447::Guest.new("Ana", 1, true), Ara5447::Guest.new("Bob", 1)]
moments = [Ara5447::Moment.new("19:00", "arrival"), Ara5447::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara5447.tasks_done(tasks)}/#{tasks.size} (#{Ara5447.progress(Ara5447.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara5447.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara5447.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara5447.budget_share(195.5, guests.size)}"
puts Ara5447.retrospective(moments, lang)
puts Ara5447.welcome("Allyson", lang)

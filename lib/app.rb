require 'dotenv'
Dotenv.load

def select_journalists
  journalists = [
    "@jcunniet", "@Aziliz31","@ssoumier","@marionsouzeau",
    "@gaellombart","@bendarag","@AurelieLebelle",
    "@julienduffe","@thomaspoupeau","@LilyRossignol"
  ]

  journalists.sample(5)
end

def send_tweets_simulated(handles)
  handles.each do |handle|
    message = "#{handle} Bonjour ! Merci pour votre travail 🙌 #hello_world"
    puts "📢 Tweet envoyé : #{message}"
    sleep 1
  end
end

def like_hello_world_simulated
  puts "\n❤️  Simulation : Like des 25 derniers tweets #hello_world"
  25.times do |i|
    puts "👍 Like du tweet ##{i + 1}"
  end
end

def follow_hello_world_simulated
  puts "\n👤 Simulation : Follow des 20 derniers comptes #hello_world"
  20.times do |i|
    puts "🤝 Follow du compte ##{i + 1}"
  end
end

# PROGRAMME PRINCIPAL

puts "🤖 Lancement du Bot Twitter Simulé"
puts "-----------------------------------"

selected = select_journalists
send_tweets_simulated(selected)
like_hello_world_simulated
follow_hello_world_simulated

puts "\n✅ Mission accomplie !"

SEED_PASSWORD = "password" # everyone's password is "password"

def attach_seed_file(record, attachment_name, path)
  path = Rails.root.join(path)
  return unless path.exist?

  record.public_send(attachment_name).attach(
    io: File.open(path, "rb"),
    filename: path.basename.to_s,
    content_type: Marcel::MimeType.for(path, name: path.basename.to_s)
  )
end

def seed_user(email_address, admin: false, avatar: "Default_pfp.jpg")
  user = User.find_or_create_by!(email_address: email_address) do |u|
    u.password = SEED_PASSWORD
    u.admin = admin
  end
  user.update!(admin: admin)

  unless user.avatar.attached?
    avatar_path = if Rails.root.join("db/seeds/avatars", avatar).exist?
      "db/seeds/avatars/#{avatar}"
    else
      "app/assets/images/#{avatar}"
    end
    attach_seed_file(user, :avatar, avatar_path)
  end

  user
end

def seed_artist(name:, bio:, user: nil)
  artist = if user
    user.artist || user.build_artist
  else
    Artist.find_or_initialize_by(name: name, user_id: nil)
  end

  artist.name = name
  artist.bio = bio
  artist.user = user
  artist.save!
  artist
end

def seed_artwork(artist, title, description, image_filename)
  artwork = artist.artworks.find_or_initialize_by(title: title)
  artwork.description = description
  attach_seed_file(artwork, :image, "db/seeds/art/#{image_filename}") unless artwork.image.attached?
  artwork.save!
  artwork
end

users_by_email = {
  admin: seed_user("admin@example.com", admin: true),
  alice: seed_user("alice@example.com", avatar: "placeholder.png"),
  bob: seed_user("bob@example.com", avatar: "cleanies.gif"),
  yuan: seed_user("yuan@example.com", avatar: "yuanwangpfp.png"),
  jemian: seed_user("jemian@example.com"),
  billfoot: seed_user("billfoot@example.com", avatar: "therock.gif"),
  chungus: seed_user("chungus@example.com")
}

artists_by_name = {
  "Alice Chen" => seed_artist(
    name: "Alice Chen",
    bio: "Contemporary painter exploring light and memory.",
    user: users_by_email[:alice]
  ),
  "Bob Buttocks" => seed_artist(
    name: "Bob Buttocks",
    bio: "Very epic comic maker",
    user: users_by_email[:bob]
  ),
  "Studio Collective" => seed_artist(
    name: "Studio Collective",
    bio: "Admin-managed artist without a linked user account."
  ),
  "Yuan Wang" => seed_artist(
    name: "Yuan Wang",
    bio: "Painter and collector.",
    user: users_by_email[:yuan]
  ),
  "Bill Foot" => seed_artist(
    name: "Bill Foot",
    bio: "Hello my name is Bill.",
    user: users_by_email[:billfoot]
  )
}

artworks_by_title = {}.tap do |artworks|
  [
  [ "Bob Buttocks", "Three Musketeers", "They like to draw!", "three-musketeers.jpg" ],
  [ "Yuan Wang", "Mr Teeth", "He has a BIG smile.", "mr-teeth.jpg" ],
  [ "Bill Foot", "Chicken, my friend", "A homage to the game Counter-Strike: Global Offensive.", "chicken-my-friend.jpg" ],
  [ "Bob Buttocks", "Mitchell", "I think that name fits this character.", "mitchell.jpg" ],
  [ "Bob Buttocks", "Double Dingus", "They are two dinguses. They share the same brain.", "double-dingus.jpg" ],
  [ "Bob Buttocks", "Volvy's Big Wave", "This is Volvy. He has one very large arm. He represents the game publisher Devolver Digital.", "volvy.jpg" ],
  [ "Bob Buttocks", "Piku's Birthday", "This is Piku from the game Pikuniku. He is celebrating his birthday!", "pikuniku.jpg" ],
  [ "Bob Buttocks", "Steve the Lizard", "This is Steve. He is a lizard. I don't actually know what his name is but he looks like a Steve.", "lizard.jpg" ],
  [ "Bob Buttocks", "Cursed Spongebob", "Spongebob, but he has been transformed into a sinister version", "cursedbob.jpg" ],
  [ "Bob Buttocks", "Cursed Squidward", "Squidward looks very unusual today...", "cursedsquidward.jpg" ],
  [ "Bob Buttocks", "Cursed Patrick", "Patrick also looks very weird now. But you can tell it is his birthday.", "cursedpatrick.jpg" ],
  [ "Bob Buttocks", "Impending Doom", "There shall be a quiz. Good news for professor, because he will have more art to add to his collection", "impendingdoom.jpg" ],
  [ "Bob Buttocks", "Stunned Duo", "These two are shocked by some big news.", "stunned_duo.jpg" ],
  [ "Bob Buttocks", "Good News", "No midterm, just final", "goodnews.jpg" ],
  [ "Bob Buttocks", "Happy Hersheys", "They look very happy. They are reacting to good news!", "happy_hersheys.jpg" ],
  [ "Bob Buttocks", "Dancing Pigs", "These pigs seem to be dancing after hearing good news!", "dancing_pigs.jpg" ],
  [ "Bob Buttocks", "Celebrating Pencil", "This pencil also seems to be celebrating good news.", "celebrating_pencil.jpg" ],
  [ "Bob Buttocks", "Fishman", "Who knows what he may be pondering under the sea...", "fishman.jpg" ],
  [ "Bob Buttocks", "Ubiquitous Owl", "She is sitting on a branch, thinking about going to the mall later with her friends", "ubiquitous_owl.jpg" ],
  [ "Bob Buttocks", "Curiosity", "What could he possibly be looking at?", "curiosity.jpg" ],
  [ "Bob Buttocks", "Romantic Creature", "", "romantic_creature.jpg" ],
  [ "Bob Buttocks", "Cute Companion", "You may not notice, but it is blushing as a reaction to a complement", "cute_companion.jpg" ],
  [ "Bob Buttocks", "Baba Brings The News", "Baba from the game \"Baba is You\" delivers big news to shocked students", "news_from_baba.jpg" ],
  [ "Bob Buttocks", "Good Results", "Even though the score is not perfect, the dog is very happy", "dogquiz.png" ],
  [ "Bob Buttocks", "Pondering Professor", "What could he be thinking about? Or looking at?", "pondering_professor.jpg" ],
  [ "Bob Buttocks", "Confused Agreement", "\"I don't know what you said but I shall agree anyway!\"", "confused_agreement.jpg" ],
  [ "Bob Buttocks", "A very angry bird", "This bird will do anything to defend its eggs.", "angry_bird.jpg" ],
  [ "Bob Buttocks", "Rick the Robot", "He is very polite.", "rick_the_robot.jpg" ],
  [ "Bob Buttocks", "The Last Resort", "Some quizzes may require extreme measures", "the_last_resort.jpg" ],
  [ "Bob Buttocks", "Don't look behind!", "It is very creepy.", "dont_look_behind.jpg" ],
  [ "Bob Buttocks", "Final Farewell", "You will miss us all. And I will miss you.", "farewell.jpg" ]
  ].each do |artist_name, title, description, image_filename|
    artworks[title] = seed_artwork(artists_by_name.fetch(artist_name), title, description, image_filename)
  end
end

[
  [ "Three Musketeers", users_by_email[:yuan], "Wow, this is very good. I will add this to my collection." ],
  [ "Volvy's Big Wave", users_by_email[:bob], "Wow" ],
  [ "Final Farewell", users_by_email[:admin], "As admin, I shall leave my comment here!" ],
  [ "Final Farewell", users_by_email[:bob], "Farewell, professor Wang!" ],
  [ "Chicken, my friend", users_by_email[:billfoot], "I am very proud of this." ],
  [ "Rick the Robot", users_by_email[:admin], "I love Rick" ]
].each do |artwork_title, user, body|
  artwork = artworks_by_title.fetch(artwork_title)
  Comment.find_or_create_by!(artwork: artwork, user: user, body: body)
end

[
  [ "Chicken, my friend", users_by_email[:bob] ],
  [ "Final Farewell", users_by_email[:bob] ]
].each do |artwork_title, user|
  artwork = artworks_by_title.fetch(artwork_title)
  Favorite.find_or_create_by!(artwork: artwork, user: user)
end

exhibitions_by_title = {
  "Summer Showcase" => Exhibition.find_or_create_by!(title: "Summer Showcase") do |exhibition|
    exhibition.description = "A curated selection of new works for the summer"
    exhibition.starts_on = Date.new(2026, 6, 19)
    exhibition.ends_on = Date.new(2026, 7, 12)
  end,
  "Quiz Art" => Exhibition.find_or_create_by!(title: "Quiz Art") do |exhibition|
    exhibition.description = "Amazing Art drawn on quizzes"
    exhibition.starts_on = Date.new(2026, 7, 13)
    exhibition.ends_on = Date.new(2026, 8, 11)
  end,
  "Spring Showcase" => Exhibition.find_or_create_by!(title: "Spring Showcase") do |exhibition|
    exhibition.description = "A curated selection of new works for the spring season."
    exhibition.starts_on = Date.new(2026, 6, 13)
    exhibition.ends_on = Date.new(2026, 7, 13)
  end,
  "Emerging Voices" => Exhibition.find_or_create_by!(title: "Emerging Voices") do |exhibition|
    exhibition.description = "Work from artists submitting through the gallery platform."
    exhibition.starts_on = Date.new(2026, 7, 14)
    exhibition.ends_on = Date.new(2026, 8, 12)
  end
}

[
  [ "Quiz Art", "A very angry bird", users_by_email[:bob] ],
  [ "Quiz Art", "Baba Brings The News", users_by_email[:bob] ],
  [ "Quiz Art", "Celebrating Pencil", users_by_email[:bob] ],
  [ "Quiz Art", "Confused Agreement", users_by_email[:bob] ],
  [ "Quiz Art", "Cute Companion", users_by_email[:bob] ],
  [ "Quiz Art", "Don't look behind!", users_by_email[:bob] ],
  [ "Quiz Art", "Final Farewell", users_by_email[:bob] ],
  [ "Summer Showcase", "Final Farewell", users_by_email[:bob] ],
  [ "Summer Showcase", "Fishman", users_by_email[:bob] ]
].each do |exhibition_title, artwork_title, submitted_by|
  exhibition = exhibitions_by_title.fetch(exhibition_title)
  artwork = artworks_by_title.fetch(artwork_title)
  submission = ExhibitionArtwork.find_or_initialize_by(exhibition: exhibition, artwork: artwork)
  submission.submitted_by = submitted_by
  submission.status = :approved
  submission.save!
end

puts "Seeded gallery data"
puts "Admin: admin@example.com / #{SEED_PASSWORD}"
puts "Users: alice@example.com, bob@example.com, yuan@example.com, jemian@example.com, billfoot@example.com, chungus@example.com / #{SEED_PASSWORD}"

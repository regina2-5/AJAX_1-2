require 'faker'

10.times do
  Email.create!(
    object: Faker::Lorem.sentence(word_count: 4),
    body: Faker::Lorem.paragraph(sentence_count: 6),
    read: [true, false].sample
  )
end

puts "Seeded #{Email.count} emails"

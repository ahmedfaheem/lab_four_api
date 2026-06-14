# Seed data for Users and Posts (1:M relationship)
User.destroy_all
Post.destroy_all

alice = User.create!(name: "Alice Johnson", email: "alice@example.com")
bob   = User.create!(name: "Bob Smith",    email: "bob@example.com")

Post.create!(title: "Alice's First Post",  body: "Hello from Alice!",         user: alice)
Post.create!(title: "Alice's Second Post", body: "Rails API is awesome.",      user: alice)
Post.create!(title: "Bob's First Post",    body: "Learning REST with Rails.",  user: bob)

puts "Seeded #{User.count} users and #{Post.count} posts."

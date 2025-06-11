# Clear existing data
User.destroy_all

# Sample users
User.create!([
  { name: "Alice", email: "alice@example.com", password: "password" },
  { name: "Bob", email: "bob@example.com", password: "password" },
  { name: "Charlie", email: "charlie@example.com", password: "password" }
])

puts "Seeded #{User.count} users."

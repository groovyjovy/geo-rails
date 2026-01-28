factory = RGeo::Geographic.spherical_factory(srid: 4326)

alice = User.find_or_create_by!(email: "alice@example.com") { |u| u.name = "Alice" }
bob = User.find_or_create_by!(email: "bob@example.com") { |u| u.name = "Bob" }

[
  { name: "Tokyo Tower", description: "Iconic red tower in Minato",
    lonlat: factory.point(139.7454, 35.6586), user: alice },
  { name: "Tokyo Skytree", description: "Tallest structure in Japan",
    lonlat: factory.point(139.8107, 35.7101), user: alice },
  { name: "Shibuya Crossing", description: "Famous pedestrian scramble",
    lonlat: factory.point(139.7005, 35.6595), user: bob },
  { name: "Senso-ji Temple", description: "Oldest temple in Tokyo",
    lonlat: factory.point(139.7966, 35.7148), user: bob },
  { name: "Meiji Shrine", description: "Shinto shrine in Shibuya",
    lonlat: factory.point(139.6993, 35.6764), user: alice },
  { name: "Imperial Palace", description: "Primary residence of the Emperor",
    lonlat: factory.point(139.7528, 35.6852), user: bob },
].each do |attrs|
  Point.find_or_create_by!(name: attrs[:name]) { |p|
    p.description = attrs[:description]
    p.lonlat = attrs[:lonlat]
    p.user = attrs[:user]
  }
end

puts "Seeded #{User.count} users and #{Point.count} points."

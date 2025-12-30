# Grupy
puts "Seeding groups..."
["Serwerownia A", "Urządzenia sieciowe", "Krytyczne", "Biuro", "Testowe"].each do |group_name|
  Group.find_or_create_by!(name: group_name)
end

# Kategorie - Używamy spójnej palety kolorów z application.html.erb
puts "Seeding categories..."
categories = [
  { name: "Serwer", color: "#f59e0b" },       # Warning (Amber)
  { name: "Router", color: "#4f46e5" },       # Primary (Indigo)
  { name: "Switch", color: "#3b82f6" },       # Info (Blue)
  { name: "Access Point", color: "#10b981" }, # Success (Emerald)
  { name: "Kamera IP", color: "#ec4899" },    # Pink (dla odmiany)
  { name: "Drukarka", color: "#6b7280" },     # Gray (Muted)
  { name: "PC/Laptop", color: "#8b5cf6" },    # Violet
  { name: "Inne", color: "#1f2937" }          # Dark Gray
]

categories.each do |cat|
  # Znajdz lub stworz, a potem zaktualizuj kolor (zeby naprawic stare wpisy)
  category = Category.find_or_create_by(name: cat[:name])
  category.update(color: cat[:color])
end

puts "Done."

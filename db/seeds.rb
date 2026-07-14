admin = User.find_or_initialize_by(email: "admin@glamourwears.com")
admin.assign_attributes(
  name: "Glamour Wears Admin",
  phone: "08000000000",
  role: :super_admin,
  password: "password123",
  password_confirmation: "password123"
)
admin.save!

StoreSetting.current.update!(
  address: "Glamour Wears store address coming soon",
  phone: "08000000000",
  whatsapp: "2348000000000",
  opening_hours: "Monday - Saturday\n10:00 AM - 6:00 PM",
  pickup_instructions: "Bring your pickup code and order confirmation when collecting in-store.",
  delivery_instructions: "Delivery timing is confirmed after payment."
)

categories = [
  ["Women's Gowns", "womens-gowns", "Premium thrift gowns curated for daily style and events."],
  ["Men's Clothing", "mens-clothing", "Clean, stylish thrift finds for men."],
  ["Headties", "headties", "Headties for cultural looks, occasions, and everyday styling."],
  ["Unsewn Materials", "unsewn-materials", "Fabric textures and materials ready for tailoring."],
  ["New Arrivals", "new-arrivals", "Freshly uploaded Glamour Wears items."],
  ["Latest Drop", "latest-drop", "Products from the latest scheduled release."],
  ["Sold Out", "sold-out", "Previously sold pieces for archive and inspiration."],
  ["Coming Soon", "coming-soon", "Items being prepared for a future drop."]
].each_with_object({}) do |(name, slug, description), memo|
  category = Category.find_or_initialize_by(name: name)
  category.slug = slug
  category.description = description
  category.save!
  memo[name] = category
end

sample_products = [
  {
    name: "Emerald Evening Gown",
    category: categories["Women's Gowns"],
    price: 28000,
    size: "M",
    color: "Emerald",
    material: "Satin blend",
    condition: "Excellent thrift condition",
    measurements: "Bust: 36 in\nWaist: 30 in\nLength: 58 in",
    featured: true
  },
  {
    name: "Burgundy Sunday Gown",
    category: categories["Women's Gowns"],
    price: 24000,
    size: "L",
    color: "Burgundy",
    material: "Crepe",
    condition: "Very good thrift condition",
    measurements: "Bust: 38 in\nWaist: 32 in\nLength: 57 in",
    featured: true
  },
  {
    name: "Classic Men's Linen Shirt",
    category: categories["Men's Clothing"],
    price: 12000,
    size: "L",
    color: "Ivory",
    material: "Linen",
    condition: "Good thrift condition"
  },
  {
    name: "Gold Pattern Headtie",
    category: categories["Headties"],
    price: 8000,
    color: "Gold",
    material: "Structured gele fabric",
    condition: "Excellent thrift condition"
  },
  {
    name: "Textured Ankara Material",
    category: categories["Unsewn Materials"],
    price: 18000,
    color: "Green and wine",
    material: "Ankara cotton",
    condition: "New old stock"
  }
]

products = sample_products.map do |attributes|
  Product.find_or_create_by!(slug: attributes[:name].parameterize) do |product|
    product.assign_attributes(
      attributes.merge(
        description: "Curated by Glamour Wears for stylish everyday living.",
        quantity: 1,
        status: :available,
        pickup_available: true,
        delivery_available: true,
        published: true
      )
    )
  end
end

drop = Drop.find_or_create_by!(slug: "friday-night-gown-gala-drop") do |record|
  record.name = "Friday Night Gown Gala Drop"
  record.description = "A gown-first Glamour Wears drop with elegant one-of-one finds."
  record.starts_at = 1.day.ago
  record.ends_at = 6.days.from_now
  record.status = :live
  record.featured = true
end

drop.products = products.first(4)
drop.save!


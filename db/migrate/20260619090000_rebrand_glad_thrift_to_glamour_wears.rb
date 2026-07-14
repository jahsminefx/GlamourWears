class RebrandGladThriftToGlamourWears < ActiveRecord::Migration[8.1]
  class MigrationStoreSetting < ActiveRecord::Base
    self.table_name = "store_settings"
  end

  class MigrationUser < ActiveRecord::Base
    self.table_name = "users"
  end

  class MigrationCategory < ActiveRecord::Base
    self.table_name = "categories"
  end

  class MigrationProduct < ActiveRecord::Base
    self.table_name = "products"
  end

  class MigrationDrop < ActiveRecord::Base
    self.table_name = "drops"
  end

  def up
    change_column_default :store_settings, :store_name, from: "Glad Thrift", to: "Glamour Wears"

    MigrationStoreSetting.where(store_name: "Glad Thrift").update_all(store_name: "Glamour Wears")
    MigrationStoreSetting.where(address: "Glad Thrift store address coming soon").update_all(address: "Glamour Wears store address coming soon")

    if MigrationUser.where(email: "admin@glamourwears.com").none?
      MigrationUser.where(email: "admin@gladthrift.com").update_all(email: "admin@glamourwears.com", name: "Glamour Wears Admin")
    else
      MigrationUser.where(email: "admin@gladthrift.com").update_all(name: "Glamour Wears Admin")
    end

    MigrationCategory.where(description: "Freshly uploaded Glad Thrift items.").update_all(description: "Freshly uploaded Glamour Wears items.")
    MigrationProduct.where(description: "Curated by Glad Thrift for stylish everyday living.").update_all(description: "Curated by Glamour Wears for stylish everyday living.")
    MigrationDrop.where(description: "A gown-first Glad Thrift drop with elegant one-of-one finds.").update_all(description: "A gown-first Glamour Wears drop with elegant one-of-one finds.")
  end

  def down
    change_column_default :store_settings, :store_name, from: "Glamour Wears", to: "Glad Thrift"

    MigrationStoreSetting.where(store_name: "Glamour Wears").update_all(store_name: "Glad Thrift")
    MigrationStoreSetting.where(address: "Glamour Wears store address coming soon").update_all(address: "Glad Thrift store address coming soon")
    MigrationUser.where(email: "admin@glamourwears.com").update_all(email: "admin@gladthrift.com", name: "Glad Thrift Admin")
    MigrationCategory.where(description: "Freshly uploaded Glamour Wears items.").update_all(description: "Freshly uploaded Glad Thrift items.")
    MigrationProduct.where(description: "Curated by Glamour Wears for stylish everyday living.").update_all(description: "Curated by Glad Thrift for stylish everyday living.")
    MigrationDrop.where(description: "A gown-first Glamour Wears drop with elegant one-of-one finds.").update_all(description: "A gown-first Glad Thrift drop with elegant one-of-one finds.")
  end
end

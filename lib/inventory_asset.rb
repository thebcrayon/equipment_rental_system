# frozen_string_literal: true

# afdf
class InventoryAsset
  def initialize(name)
    @id = create_asset_id
    @name = name
  end

  def create_asset_id
    number = self.class.count
    letter = self.class.to_s.chr
    letter + number.to_s.rjust(3, '0')
  end
end

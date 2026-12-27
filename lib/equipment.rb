# frozen_string_literal: true

require_relative 'inventory_asset'
# Equipment Class:
# Each piece of equipment has a unique ID, name, category, positive daily rental rate and availability status.
# Multiple pieces may share a name but must have distinct IDs.
class Equipment < InventoryAsset
  @all = []

  class << self
    attr_reader :all
  end

  def self.count
    @all.length
  end

  attr_reader :id, :name, :category

  def initialize(name, category)
    super(name)
    @category = category
  end

  # def make_id
  #   number = self.class.count
  #   letter = self.class.to_s.chr
  #   letter + number.to_s.rjust(3, '0')
  # end
end

a = Equipment.new('Cordless Drill', 'Tools')
b = Equipment.new('Cordless Drill', 'Tools')
c = Equipment.new('Cordless Drill', 'Tools')
p a
p b
p c
p Equipment.count

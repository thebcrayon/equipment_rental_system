# frozen_string_literal: true

require_relative 'inventory_asset'
# Custmor Class: Each customer has a unique ID and name
class Customer < InventoryAsset
  @all = []

  class << self
    attr_reader :all
  end

  def self.count
    @all.count
  end
  attr_reader :id, :name

  def initialize(name = Object.new)
    super
  end
end

a = Customer.new('John')
b = Customer.new('Jim')
c = Customer.new('Bill')
p a
p b
p c
p Customer.count

# frozen_string_literal: true

require_relative 'dataset'
require_relative 'equipment'
# Inventory Class: keeps track of items going in and out.
# Associates customers to rentals. Asks Equipment to update it's
# attributes
class Inventory
  attr_reader :all

  def initialize(data)
    @all = []
    data.each do |item|
      @all << Equipment.new(item[:name], item[:category], item[:rate], item[:available])
    end
  end

  def all_equipment
    @all.select.map(&:to_h)
  end

  def available_equipment
    @all.select(&:available).map(&:to_h)
  end

  def equipment_by_id(id)
    @all.find { |equipment| equipment.id == id }
  end

  def equipment_rented
    @all.reject(&:available)
  end
end

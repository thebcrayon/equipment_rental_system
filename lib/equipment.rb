# frozen_string_literal: true

# Equipment Class:
# Each piece of equipment has a unique ID, name, category, positive daily rental rate and availability status.
# Multiple pieces may share a name but must have distinct IDs.
class Equipment
  @next_id = 0

  class << self
    attr_accessor :next_id
  end

  attr_reader :id, :name, :category, :rate
  attr_accessor :available

  def initialize(name, category, rate, available)
    self.class.next_id += 1
    @id = create_id
    @name = name
    @category = category
    @rate = rate
    @available = available
  end

  def change_rate(new_rate)
    return :invalid_rate unless valid_rate(new_rate)

    @rate = new_rate
    :rate_changed
  end

  def check_in
    return :item_already_checked_in if available

    toggle_availability
    :item_checked_in
  end

  def check_out
    return :item_not_available unless available

    toggle_availability
    :item_checked_out
  end

  def create_id
    number = self.class.next_id
    letter = self.class.to_s.chr
    letter + number.to_s.rjust(3, '0')
  end

  def to_h
    {
      id: @id,
      name: @name,
      category: @category,
      rate: @rate,
      available: @available
    }
  end

  private

  def toggle_availability
    self.available = !available
  end

  def valid_rate(new_rate)
    new_rate.positive?
  end
end

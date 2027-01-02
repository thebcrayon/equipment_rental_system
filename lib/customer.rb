# frozen_string_literal: true

# Equipment Class:
# Each piece of equipment has a unique ID, name, category, positive daily rental rate and availability status.
# Multiple pieces may share a name but must have distinct IDs.
class Customer
  @next_id = 0
  @all = []
  class << self
    attr_accessor :next_id, :all
  end

  def self.highest_spending_customer
    @all.max_by(&:total_paid).name
  end

  attr_reader :id, :name, :total_paid

  def initialize(name)
    self.class.next_id += 1
    @id = create_id
    @name = name
    @rentals = []
    @total_paid = 0
    self.class.all << self
  end

  def add_rental(rental)
    @rentals << rental
  end

  def charge(price)
    @total_paid += price
  end

  def create_id
    number = self.class.next_id
    letter = self.class.to_s.chr
    letter + number.to_s.rjust(3, '0')
  end

  def rentals_by_status(status)
    @rentals.select { |rental| rental.status == status }
  end

  def to_h
    {
      id: @id,
      name: @name,
      rentals: @rentals,
      total_paid: @total_paid
    }
  end
end

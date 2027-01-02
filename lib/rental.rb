# frozen_string_literal: true

# Rental Class:
class Rental
  @next_id = 0
  @all = []
  DISCOUNT_FACTOR = 10
  DISCOUNT_THRESHOLD = 7
  MAX_DISCOUNT = 20

  class << self
    attr_accessor :next_id, :all
  end

  def self.create_rental(customer, rental_duration, equipment)
    return false unless equipment.is_a?(Equipment) && customer.is_a?(Customer)

    invariants = [equipment.available,
                  rental_duration.positive?,
                  rental_duration.is_a?(Integer)]
    return false unless invariants.all?

    new(customer, rental_duration, equipment)
  end

  def self.rentals_by_customer(customer, status)
    @all.select { |rental| rental.customer == customer && rental.status == status }
  end

  def self.total_revenue
    @all.select { |rental| rental.status == :complete }
        .sum(&:rental_total)
  end

  def self.total_revenue_by_category(category)
    @all.select { |rental| rental.status == :complete }
        .select { |rental| rental.equipment.category == category }
        .sum(&:rental_total)
  end

  private_class_method :new
  attr_reader :customer, :rental_duration, :equipment, :inventory, :rental_id, :status, :rental_total
  attr_accessor :active_rate

  def initialize(customer, rental_duration, equipment)
    self.class.next_id += 1
    @rental_id = create_id
    @customer = customer
    @rental_duration = rental_duration
    @equipment = equipment
    @active_rate = equipment.rate
    @rental_total = 0
    @status = :active
    self.class.all << self
    rent
  end

  def create_id
    number = self.class.next_id
    letter = self.class.to_s.chr
    letter + number.to_s.rjust(3, '0')
  end

  def return
    return false unless status == :active

    equipment.check_in
    charge_customer(calculate_payment)
    @status = :complete
  end

  private

  def calculate_payment
    clamped_rate = ((rental_duration / DISCOUNT_THRESHOLD) * DISCOUNT_FACTOR).clamp(0, MAX_DISCOUNT)
    discount_rate = clamped_rate / 100.0
    base_rate = active_rate * rental_duration
    @rental_total = base_rate - (base_rate * discount_rate)
  end

  def charge_customer(total)
    customer.charge(total)
  end

  def rent
    return false unless status == :active

    equipment.check_out
    customer.add_rental(self)
  end
end

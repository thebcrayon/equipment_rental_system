# frozen_string_literal: true

require_relative 'dataset'
require_relative 'customer'
require_relative 'equipment'
require_relative 'inventory'
require_relative 'rental'

# RentalController: Controller class
class RentalControllerCLI
  private_class_method :new

  def self.set_up
    customers = []
    inventory = Inventory.new(INVENTORY)
    CUSTOMERS.each { |item| customers << Customer.new(item[:name]) }
    new(inventory, customers)
  end

  def initialize(inventory, customers)
    @inventory = inventory
    @customers = customers
    @main_menu = ['view available equipment', 'view registerd customers',
                  'rent equipment', 'return equipment', 'change rental rate',
                  'view customer history', 'view business report']
    run
  end

  def run
    prompt_main_menu
  end

  private

  def available_equipment
    @inventory.available_equipment
  end

  def clear_screen
    print "\e[2J\e[3J\e[H"
  end

  def customers
    @customers.map(&:to_h)
  end

  def display_list(list)
    print_menu_title(list.first)
    list.each.with_index do |item, index|
      next if index.zero?

      element = item.is_a?(Hash) ? item[:name] : item
      puts "#{index}. #{element.capitalize}"
    end
  end

  def main_menu?(list)
    list.all? { |item| item.is_a?(String) }
  end

  def make_menu(list, title)
    list.unshift(title)
    list.push('Exit Program') if main_menu?(list)
    list.push('Back to Main Menu') unless main_menu?(list)
    list
  end

  def print_menu_title(title)
    line = '-' * title.size
    puts "#{line}\n#{title.upcase}\n#{line}"
  end

  def create_menu_prompt(menu)
    display_list(menu)
    print "\nSelect an option: "
  end

  def prompt_main_menu
    menu = make_menu(@main_menu, 'main menu')
    loop do
      clear_screen
      create_menu_prompt(menu)
      selection = validate_choice(gets.chomp.to_i, menu.size)

      case selection
      when 1 then prompt_available_equipment
      when 2 then prompt_registered_customers
      when menu.size - 1 then break
      end
    end
  end

  def prompt_available_equipment
    menu = make_menu(available_equipment, 'available equipment')
    loop do
      clear_screen
      create_menu_prompt(menu)
      selection = validate_choice(gets.chomp.to_i, menu.size)

      case selection
      when menu.size - 1 then break
      end
    end
  end

  def prompt_registered_customers
    menu = make_menu(customers, 'registered customers')
    loop do
      clear_screen
      create_menu_prompt(menu)
      selection = validate_choice(gets.chomp.to_i, menu.size)

      case selection
      when menu.size - 1 then break
      end
    end
  end

  def validate_choice(user_input, limit)
    until user_input.to_i.between?(1, limit)
      print "\nInvalid entry from valid check, please try again: "
      user_input = gets.chomp.to_i
    end
    user_input.to_i
  end
end

controller = RentalControllerCLI.set_up
# controller.view_available_equipment
# controller.view_customers

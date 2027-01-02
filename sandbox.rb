# frozen_string_literal: true

def display_customers(customers)
  customers.each.with_index(1) do |customer, index|
    puts "#{index}. #{customer.capitalize}"
  end
  puts '0. Cancel'
end

def main_menu
  customers = %w[Alice Marcus Sofia Daniel]
  loop do
    puts 'Main Menu'
    puts '1. Select Customer'
    puts '0. Exit Program'
    main_choice = gets.chomp.to_i

    case main_choice
    when 0 then break
    when 1
      selected_customer = sub_menu(customers)
      puts selected_customer
    else puts('please enter a valid option')
    end
  end
end

def say_hello(name)
  puts "Hello, #{name}!"
end

def sub_menu(customers)
  loop do
    puts 'Select Customer'
    display_customers(customers)
    submenu_choice = gets.chomp.to_i

    case submenu_choice
    when 0 then break
    when 1..customers.size then return customers[submenu_choice - 1]
    else puts('please enter a valid option')
    end
  end
end

main_menu

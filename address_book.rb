# =============================================================================
# Address Book - Command Line Application in Ruby
# Proposed and Designed in Ruby 4.0.3 on Friday 27th of March, 2026
# by Aaron KALAJI, 3rd year Software Engineering Student
# SN: 10670705, ECU JOONDALUP CAMPUS
# =============================================================================

require 'json'

# -----------------------------------------------------------------------------
# Contact Class 22/3/26
# Represents a single contact entry in the address book
# -----------------------------------------------------------------------------
class Contact
  attr_accessor :name, :phone, :email, :address, :date

  def initialize(name, phone, email, address, date)
    @name    = name
    @phone   = phone
    @email   = email
    @address = address
    @date    = date  # stored as an integer, e.g. YYYYMMDD
  end

  # Returns true if the contact's name or date matches the query string
  def matches?(query)
    @name.downcase.include?(query.downcase) ||
      @date.to_s.include?(query)
  end

  # Print a single contact
  def display
    puts "-" * 40
    puts "  Name    : #{@name}"
    puts "  Phone   : #{@phone}"
    puts "  Email   : #{@email}"
    puts "  Address : #{@address}"
    puts "  Date    : #{@date}"
    puts "-" * 40
  end

  # Serialise to a string so we can ammend to JSON file
  def to_h
    { name: @name, phone: @phone, email: @email, address: @address, date: @date }
  end
end

# -----------------------------------------------------------------------------
# AddressBook Class 25/3/26
# Manages the collection of contacts and handles persistence
# -----------------------------------------------------------------------------
class AddressBook
  FILEPATH = "contacts.json"

  def initialize
    @contacts = []
    @filepath = FILEPATH
    load
  end

  # Add a new contact to the book
  def add_contact(name, phone, email, address, date)
    @contacts << Contact.new(name, phone, email, address, date)
    save
    puts "\n✓ Contact '#{name}' added successfully."
  end

  # Return the full list of contacts
  def list_contacts
    @contacts
  end

  # Return all contacts whose name or date matches the query
  def search_contact(query)
    @contacts.select { |c| c.matches?(query) }
  end

  # Delete the first contact whose name matches exactly (case-insensitive)
  # Returns true on success, false if no match was found
  def delete_contact(name)
    target = @contacts.find { |c| c.name.downcase == name.downcase }
    return false unless target

    @contacts.delete(target)
    save
    true
  end

  private

  # Persist contacts to a JSON file
  def save
    File.write(@filepath, JSON.pretty_generate(@contacts.map(&:to_h)))
  end

  # Load contacts from the JSON file (creates an empty file if absent)
  def load
    # If file doesn't exist → create it with empty array
    unless File.exist?(@filepath)
      File.write(@filepath, JSON.pretty_generate([]))
      @contacts = []
      return
    end
  
    raw = JSON.parse(File.read(@filepath), symbolize_names: true)
    @contacts = raw.map do |h|
      Contact.new(h[:name], h[:phone], h[:email], h[:address], h[:date])
    end
  
  rescue JSON::ParserError
    @contacts = []
  end
end

# =============================================================================
# Command Line Interface 27/3/26
# =============================================================================

def print_menu
  puts "\n" + "=" * 40
  puts "       ADDRESS BOOK"
  puts "=" * 40
  puts "  1. Add contact"
  puts "  2. List all contacts"
  puts "  3. Search for a contact"
  puts "  4. Delete a contact"
  puts "  5. Exit"
  puts "=" * 40
  print "  Choose an option (1-5): "
end

def prompt(label)
  print "  #{label}: "
  gets.chomp.strip
end

book = AddressBook.new
loop do
  print_menu
  choice = gets.chomp.strip

  case choice

  # Add contact 
  when "1"
    puts "\n-- Add New Contact --"
    name    = prompt("Name")
    phone   = prompt("Phone")
    email   = prompt("Email")
    address = prompt("Address")
    date    = prompt("Date (DDMMYYYY)").to_i
    book.add_contact(name, phone, email, address, date)

  # List contacts 
  when "2"
    contacts = book.list_contacts
    puts "\n-- All Contacts (#{contacts.size}) --"
    if contacts.empty?
      puts "  No contacts found."
    else
      contacts.each(&:display)
    end

  # Search contacts 
  when "3"
    query   = prompt("\nSearch by name or date")
    results = book.search_contact(query)
    puts "\n-- Search Results (#{results.size}) --"
    if results.empty?
      puts "  No contacts matched '#{query}'."
    else
      results.each(&:display)
    end

  # Delete contact 
  when "4"
    name = prompt("\nEnter the exact name to delete")
    if book.delete_contact(name)
      puts "\n Contact '#{name}' deleted."
    else
      puts "\n No contact named '#{name}' found."
    end

  # Exit 
  when "5"
    puts "\nGoodbye!\n"
    break

  else
    puts "\n  Invalid option. Please enter a number between 1 and 5."
  end
end
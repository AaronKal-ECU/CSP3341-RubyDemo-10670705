# Simple Address Book

A command-line address book written in Ruby. You can add, list, search and delete contacts, and everything is saved to a JSON file between runs.

![Adding and searching for a contact](docs/address-book.png)

## What I built
- A `Contact` class for each entry (name, phone, email, address, date) and an `AddressBook` class that manages the collection.
- Search by partial name or date (case-insensitive), and delete by exact name.
- Automatic saving and loading with Ruby's built-in JSON library. The data file is created on first run, and a corrupted file is handled without crashing.
- A looping menu that rejects invalid options.

## Tools & tech
Ruby, JSON (standard library).

## What I learnt
- Ruby's object model: classes, `attr_accessor`, and private methods.
- Blocks and enumerable methods such as `select`, `find` and `map` in place of manual loops.
- Serialising objects to and from JSON for simple persistence.
- How a dynamically typed language compares with the statically typed languages I'd used before.

## Run it
```
ruby address_book.rb
```
`hello.rb` is a quick check that Ruby is installed and prints its version.

Built for CSP3341 Programming Languages and Paradigms at Edith Cowan University, 2026.

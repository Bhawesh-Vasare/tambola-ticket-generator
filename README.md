# Tambola Ticket Generator

This project is a Ruby script to generate **Tambola (Housie) tickets** following standard rules.

## Features

- Generates a 3×9 Tambola ticket
- Each ticket has **15 numbers** and **12 blanks**
- Each row contains exactly 5 numbers
- Numbers in each column follow their proper range:
  - 1–9, 10–19, 20–29, ..., 80–90
- Numbers in each column are in **ascending order**
- Each column has at least one number across the ticket

## How to Run

Make sure you have Ruby installed, then run:

```bash
ruby tambola_ticket.rb

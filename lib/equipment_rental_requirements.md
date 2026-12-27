# Equipment Rental System

## Comprehensive OOP Knowledge Check

| Project detail | Scope |
|---|---|
| Difficulty | Intermediate Ruby OOP |
| Estimated time | 3–5 hours |
| Application | Interactive CLI |
| Focus | Object responsibilities, collaboration, encapsulation and state |
| Curriculum | OOP Basics — replacement for Tic Tac Toe and Mastermind |

## Goal

Design an object-oriented equipment rental management system. Customers can rent and return equipment, and the business can track availability, charges and rental history. State must persist throughout the running CLI session.

## Functional requirements

### 1. Equipment management

Each piece of equipment has a unique ID, name, category, positive daily rental rate and availability status. Multiple pieces may share a name but must have distinct IDs. Support multiple pieces of equipment.

### 2. Customer management

Each customer has a unique ID and name. Support multiple customers, multiple simultaneous rentals per customer, and repeat rentals of the same equipment after return.

### 3. Renting equipment

A registered customer can rent an available piece of equipment. Each rental tracks:

- Customer and equipment.
- Agreed rental duration (a positive integer in days).
- Daily rate at the time of rental.
- Active or completed status.

Equipment becomes unavailable when rented. Reject transactions if equipment is already rented, equipment or customer does not exist, or duration is invalid. Failed transactions must not alter system state.

### 4. Returning equipment

A return must complete the associated rental, make equipment available again, calculate the final charge and preserve completed rental history.

Reject returns when equipment is not currently rented, the customer is not the current renter, or the rental is already completed. Assume actual duration equals agreed duration.

### 5. Rental charges

Calculate charges from the agreed daily rate and duration.

| Duration | Discount |
|---|---:|
| 1–6 days | None |
| 7–13 days | 10% |
| 14+ days | 20% |

Discounts apply to individual rentals, not combined customer rentals. Round final charges to two decimal places.

### 6. Equipment rate changes

Allow daily rental rates to change. Changes affect future rentals only, not existing rentals or completed charges. Reject zero or negative rates.

### 7. Customer rental history

Retrieve a customer's active rentals, completed rentals and total completed rental charges. Completing a rental must preserve its relationship to the customer and equipment.

### 8. Business reporting

Retrieve:

- All available equipment and currently rented equipment.
- All active and completed rentals.
- Total revenue from completed rentals.
- Revenue grouped by equipment category.
- Customer with the highest total completed rental charges.

Active rentals do not count toward revenue.

### 9. Interactive CLI

Provide a functional terminal interface allowing users to:

- View available equipment and registered customers.
- Rent and return equipment.
- Change an equipment rental rate.
- View customer rental history and the business report.
- Exit the application.

Provide enough information for users to make informed transactions and communicate success or failure. Users must be able to perform repeated transactions without restarting or losing state. Invalid input must not crash the application. Plain-text output is sufficient; visual styling is not required.

## Constraints

- Use object-oriented Ruby and multiple files.
- Avoid global variables and unrestricted access to internal state.
- Encapsulate state and separate CLI interaction from business logic.
- Do not hardcode calculated results or use external gems.
- No database, file persistence, serialization, RSpec or TDD required.
- Use inheritance, modules and composition where genuinely appropriate; do not force abstractions.
- RuboCop and project planning are encouraged.

Class names, method signatures, object relationships and implementation order are intentionally left to you.

## Starting inventory

All equipment is initially available. Choose your own data representation.

| ID | Equipment | Category | Daily rate |
|---|---|---|---:|
| E001 | Cordless Drill | Tools | $15 |
| E002 | Cordless Drill | Tools | $15 |
| E003 | Pressure Washer | Tools | $40 |
| E004 | Projector | Electronics | $60 |
| E005 | Speaker System | Electronics | $45 |
| E006 | Folding Table | Furniture | $10 |
| E007 | Folding Table | Furniture | $10 |
| E008 | Party Tent | Outdoor | $80 |

| Customer ID | Name |
|---|---|
| C001 | Alice |
| C002 | Marcus |
| C003 | Sofia |
| C004 | Daniel |

## Manual verification scenario

Perform these transactions in sequence.

| Step | Action | Expected result |
|---:|---|---|
| 1 | Alice rents E001 for 3 days | Success |
| 2 | Marcus rents E001 for 5 days | Rejected |
| 3 | Marcus rents E002 for 7 days | Success |
| 4 | Sofia rents E004 for 14 days | Success |
| 5 | Alice rents E006 for 2 days | Success |
| 6 | Daniel attempts to return E001 | Rejected |
| 7 | Change E001 daily rate to $20 | Success |
| 8 | Alice returns E001 | $45.00 |
| 9 | Alice returns E006 | $20.00 |
| 10 | Marcus returns E002 | $94.50 |
| 11 | Sofia returns E004 | $672.00 |
| 12 | Daniel rents E001 for 4 days | Success |
| 13 | Daniel returns E001 | $80.00 |
| 14 | Daniel attempts to return E001 again | Rejected |
| 15 | Sofia rents E008 for 5 days | Success |

Steps 7, 8 and 12 verify that historical rates are preserved while current rates change.

## Expected final report

| Metric | Expected value |
|---|---:|
| Completed rental revenue | $911.50 |
| Available equipment | 7 |
| Rented equipment | 1 |
| Completed rentals | 5 |
| Active rentals | 1 |

### Customer spending

| Customer | Completed charges |
|---|---:|
| Sofia | $672.00 |
| Marcus | $94.50 |
| Daniel | $80.00 |
| Alice | $65.00 |

### Revenue by category

| Category | Revenue |
|---|---:|
| Electronics | $672.00 |
| Tools | $219.50 |
| Furniture | $20.00 |
| Outdoor | $0.00 |

**Highest-spending customer:** Sofia — $672.00.

**Outstanding rental:** Sofia, Party Tent (E008), 5 days, $400.00 projected charge (not yet revenue).

Sorting and displaying zero-revenue categories are optional.

## Competency checklist

- [ ] Class design and object instantiation
- [ ] Constructors and initialization
- [ ] Instance variables and object state
- [ ] Instance versus class method decisions
- [ ] Encapsulation, accessors and visibility
- [ ] Public and private interfaces
- [ ] Object collaboration and composition
- [ ] Separation of responsibilities
- [ ] State transitions and historical state preservation
- [ ] Predicate methods and validation
- [ ] CLI input, output and control flow
- [ ] Multi-file project organization
- [ ] Basic Ruby competency retention

## Mental models

- What does this object know?
- What should this object be responsible for?
- Who owns this state, and who may change it?
- What does this object need from another object?
- What information should remain private?
- What must remain true after successful and unsuccessful operations?

Build this as though it were the next Odin project immediately following Mastermind. Look up Ruby syntax as needed. Verify functionality manually through the CLI. Both functionality and architecture will be assessed; no starter code or prescribed class design is provided.

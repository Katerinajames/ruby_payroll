# Employee Payroll System (Ruby)

A simple object-oriented payroll system written in Ruby that demonstrates **inheritance**, **polymorphism**, and **method overriding**.

## Class Hierarchy
Employee (abstract) ├── SalariedEmployee ├── HourlyEmployee ├── CommissionEmployee │ └── BasePlusCommissionEmployee


### Classes Description

| Class                        | Description                                      | Earnings Calculation                          |
|-----------------------------|--------------------------------------------------|-----------------------------------------------|
| `Employee`                  | Base abstract class                              | Must be implemented by subclasses             |
| `SalariedEmployee`          | Receives a fixed weekly salary                   | Fixed salary                                  |
| `HourlyEmployee`            | Paid by the hour (with overtime)                 | hours ≤ 40 → regular<br>hours > 40 → 1.5x overtime |
| `CommissionEmployee`        | Paid based on sales                              | gross_sales × commission_rate                 |
| `BasePlusCommissionEmployee`| Commission + fixed base salary                   | base_salary + (gross_sales × commission_rate) |

## Features

- Proper validation of all monetary values and hours
- Clear English error messages
- Polymorphism (you can put different employee types in an array and call `earnings` on all of them)
- `to_s` method for nice printing
## How to Run

```bash
ruby employee_payroll.rb

Example Output

=== Employee Payroll System Demo ===

Salaried Employee: John Smith (SSN: 111-11-1111)
Earnings: $800.00
----------------------------------------
Hourly Employee: Karen Price (SSN: 222-22-2222)
Earnings: $670.00
----------------------------------------
Commission Employee: Sue Jones (SSN: 333-33-3333)
Earnings: $600.00
----------------------------------------
Base-Plus Commission Employee: Bob Lewis (SSN: 444-44-4444)
Earnings: $500.00

Polymorphic earnings calculation:
SalariedEmployee: $800.00
HourlyEmployee: $670.00
CommissionEmployee: $600.00
BasePlusCommissionEmployee: $500.00

Notes

    All validation raises ArgumentError with clear English messages.
    Overtime is calculated at 1.5× the regular hourly rate for hours above 40.
    Commission rate must be between 0.0 (exclusive) and 1.0 (exclusive).

Author

Created as a cleaned-up and improved version of a classic inheritance exercise.


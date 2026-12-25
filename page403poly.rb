
# employee_payroll.rb
# A simple employee payroll system demonstrating inheritance and polymorphism in Ruby.

class Employee
  attr_accessor :first, :last, :ssn

  def initialize(first, last, ssn)
    @first = first
    @last  = last
    @ssn   = ssn
  end

  # Abstract method – must be overridden in subclasses
  def earnings
    raise NotImplementedError, "Subclasses must implement the earnings method"
  end
  
 def to_s
    "#{@first} #{@last} (SSN: #{@ssn})"
  end
end


class SalariedEmployee < Employee
  def initialize(first, last, ssn, salary)
    super(first, last, ssn)
    self.salary = salary
  end
def salary=(salary)
    raise ArgumentError, "Salary must be greater than 0.0" unless salary > 0.0
    @salary = salary
  end

  def earnings
    @salary
  end

  def to_s
    "Salaried Employee: #{super}"
  end
end

class HourlyEmployee < Employee
  def initialize(first, last, ssn, hourly_wage, hours_worked)
    super(first, last, ssn)
    self.hourly_wage  = hourly_wage
    self.hours_worked = hours_worked
  end

  def hourly_wage=(wage)
    raise ArgumentError, "Hourly wage must be greater than 0.0" unless wage > 0.0
    @hourly_wage = wage
  end

def hours_worked=(hours)
    unless hours.between?(0.0, 168.0)
      raise ArgumentError, "Hours worked must be between 0.0 and 168.0"
    end
    @hours_worked = hours
  end

def earnings
    if @hours_worked <= 40
      @hourly_wage * @hours_worked
    else
      # Overtime: 1.5x for hours over 40
      40 * @hourly_wage + (@hours_worked - 40) * @hourly_wage * 1.5
    end
  end

  def to_s
    "Hourly Employee: #{super}"
  end
end

  class CommissionEmployee < Employee
  def initialize(first, last, ssn, gross_sales, commission_rate)
    super(first, last, ssn)
    self.gross_sales     = gross_sales
    self.commission_rate = commission_rate
  end

  def commission_rate=(rate)
    unless rate > 0.0 && rate < 1.0
      raise ArgumentError, "Commission rate must be greater than 0.0 and less than 1.0"
    end
 @commission_rate = rate
  end

  def gross_sales=(sales)
    raise ArgumentError, "Gross sales must be greater than or equal to 0.0" unless sales >= 0.0
    @gross_sales = sales
  end

  def earnings
    @gross_sales * @commission_rate
  end
  
def to_s
    "Commission Employee: #{super}"
  end
end

class BasePlusCommissionEmployee < CommissionEmployee
  def initialize(first, last, ssn, gross_sales, commission_rate, base_salary)
    super(first, last, ssn, gross_sales, commission_rate)
    self.base_salary = base_salary
  end

  def base_salary=(salary)
    raise ArgumentError, "Base salary must be greater than or equal to 0.0" unless salary >= 0.0
    @base_salary = salary
  end

  def earnings
    @base_salary + super
  end


 def to_s
    "Base-Plus Commission Employee: #{super}"
  end
end

# ====================== DEMO / TEST ======================

if __FILE__ == $0
  puts "=== Employee Payroll System Demo ===\n\n"

  employees = [
    SalariedEmployee.new("John", "Smith", "111-11-1111", 800.00),
    HourlyEmployee.new("Karen", "Price", "222-22-2222", 16.75, 40),
    CommissionEmployee.new("Sue", "Jones", "333-33-3333", 10_000, 0.06),
    BasePlusCommissionEmployee.new("Bob", "Lewis", "444-44-4444", 5_000, 0.04, 300)
  ]

  employees.each do |emp|
    puts emp
    puts "Earnings: $#{'%.2f' % emp.earnings}"
    puts "-" * 40
  end

  puts "\nPolymorphic earnings calculation:"
  employees.each { |e| puts "#{e.class}: $#{'%.2f' % e.earnings}" }
end







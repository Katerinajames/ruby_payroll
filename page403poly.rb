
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
  




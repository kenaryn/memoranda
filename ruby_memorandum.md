# Perls
The model layer is the gatekeeper between your souce code and your database.

# Lexikon
## Design pattern MVC
- Model : in charge of maintaining the state of the application and the enforcement of the business rules.
- Controller : orchestrator of the application; receive events from the outside world, interact with the other two.
- View : responsible for generating the user interface to issue to the browser.

- Active Job : framework for declaring jobs and making them run on a variety of queuing backends.
- Turbo : framework that makes easier building modern and reactive web applications.

- Iterator : a method that return successive elements from some kind of collection :
```ruby
animals = %w[ ant bee cat dog elk ]
animals.each {|animal| puts animal }
```

- Instance variable : not directly accessible outside its class. Therefore, write a method that returns its value :
```ruby
class Greeter
  def initialize(name)
    @name = name
  end
  def name  # method that return its instance variable
    @name
  end
end
```

- Class method : method prefixed by `self.` that can be called on the class generally :
```ruby
class Order < ApplicationRecord
	def self.find_all_unpaid
		self.where("paid = 0")
	end
end

to_collect = Order.find_all_unpaid
```

- Fixture : an environment in which you can run a test. In Rails : a specification of the initial contents of a model under test.


# Classes
## Access policy modifier
- The `private` directive allows only the method to be called within the same instance.
- The `protected` directe makes the instance method callable both from within the same instance and by other instances \
of the same class and its subclasses.

## Inheritance
- Subclass < Module::Class[versioned] : `CreateProducts < ActiveRecord::Migration[8.1]`

### Arguments
- Mandatory named argument : 
```ruby
class Person
  def initialize(name:)`
    @name = name
  end
end

aurele = Person.new(name: 'Aurèle')
```

### Default value
- `a ||= b` to set a default value if the first value is not set : `count ||= 0` defines `count` as 0 if `nil` or `false`.

# Ruby on Rails
## DB
- `bin/rails db:migrate:redo` : undo and reapply the last migration.
- `bin/rails runner -e <test|development|production> 'puts ActiveRecord::Base.connection_db_config.database` : prints the <environment> database's file location and name.

# IRB
## import
```ruby
require "minitest"
include Minitest::Assertions

singleton_class.attr_accessor :assertions
self.assertions = 0

refute nil
```

### alias
`alias assert_not refute`

### Uniqueness
- You can ensure that a field is unique using `SecureRandom.uuid`
# Installing Ruby compiler by source
1. Download the archive.tar.gz on official website
2. Check the downloaded archive's checksum
`sha256sum ~/Downloads/ruby-4.1.0.tar.gz
3. Extract the archive
tar xvzf ~/Download/ruby-4.1.0.tar.gz
3. Install compilation dependencies (do not install libxcrypt-devel if OS uses Musl)
`sudo xbps-install -S base-devel bison pkg-config gdbm-devel libffi-devel libyaml-devel openssl-devel readline-devel zlib-devel gmp-devel libxcrypt-devel`
4. Separate installation's future directories containing sources
```nu
mkdir ~/.src ~/.build ~/.rubies
mv ~/Downloads/ruby-4.1.0 ~/.src/ruby-4.1.0
mkdir ~/.build/ruby-4.1.0
z ~/.build/ruby-4.1.0
```
*Nota* :
- ~/.src/ruby- 4.1.0/    # sources
- ~/.build/ruby-4.1.0/   # compilation's files
- ~/.rubies/ruby-4.1.0/  # future installation

5. Temporarily neutralize custom compilation's options
```nu
hide-env CC
hide-env CFLAGS
hide-env LDFLAGS
hide-env RUBY_CONFIGURE_OPTS
```
*Nota*:
The `configure` will then choose system compiler.

6. Configure
```nu
let prefix = ($env.HOME | path join '.rubies' 'ruby-4.1.0')
~/.src/ruby-4.1.0/configure $"--prefix=($prefix)" --disable-install-doc
```

7. Compile
```nu
make -j(nproc)
make test
make install
```

*Nota*:
Try out the newly compiled binary: `~/.rubies/ruby-4.1.0/bin/ruby -v`

8. Configure environment variables
```nu
$env.PATH = ($env.PATH
| prepend ($env.GEM_HOME | path join 'bin')
| prepend ($env.RUBY_ROOT | path join 'bin')
| prepend ($env.JAVA_HOME)/bin
| append [
  # the rest of your configuration…
])
```

9. Final checks
```nu
which ruby
ruby -v
ruby -e 'require "rbconfig"; puts RbConfig.ruby'
gem env home
ruby -e 'require "openssl"; require "yaml"; require "zlib"; require "readline"; puts "Essential extensions: OK"'
gem -v
bundle -v
```
*Nota bene*:
VoidLinux's offcially maintained Ruby version *via* XBPS can cohabit with Ruby version compiled from source because the order defined in `$env.PATH` is what determines which version is used by default.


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

### Inlining
Ruby 4.1.0 makes the ZJIT faster by inlining small methods and the blocks passed to them, which means the calling copies the function's definition in stead of creating a separate set of instructions in memory. 
It reduces call-linkage overhead and can expose significant optimizations' opportunies.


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
## Dependencies

The Gemfile declares the dependency while the Gemfile.lock locks in the version used by all environments within the project.

## DB
- `bin/rails db:migrate:redo` : undo and reapply the last migration.
- `bin/rails runner -e <test|development|production> 'puts ActiveRecord::Base.connection_db_config.database` : prints the <environment> database's file location and name.

## Flash
Flash is a global mecanism stored in session and outlives a redirection, whatever may be the target controller.

## Instance variables
Rails made the instance variables available to the template from its designated controler.

## Unit test and integration test
```ruby
test "should not destroy a product with line_items" do
	# test pass if a 'RecordNotDestroyed' exception is raised
	# 0. assert_raises() starts to listen the expression within its block
	assert_raises ActiveRecord::RecordNotDestroyed do
		# The HTTP request is executed as follows:
		# 1. fetch 'rails' product in fixture
		# 2. generate URL /products/:id
		# 3. send a HTTP DELETE request to this URL
		# 4. this request triggers destroy() action from 'products_controller'
		delete product_url(products(:rails))
	  # 5. assert_raises capture the exception and validates the test
	
		assert Product.exists?(products(:rails).id)
	end
end
```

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

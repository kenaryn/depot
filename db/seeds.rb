# This file should ensure the existence of records required to run the application in every environment (production,
# development, test). The code here should be idempotent so that it can be executed at any point in every environment.
# The data can then be loaded with the bin/rails db:seed command (or created alongside the database with db:setup).
#
# Example:
#
#   ["Action", "Comedy", "Drama", "Horror"].each do |genre_name|
#     MovieGenre.find_or_create_by!(name: genre_name)
#   end
Product.delete_all
product = Product.create(title: 'Programming Ruby 4 (6th edition)',
	description:
		%(<p>
		<em>The Pragmatic Programmers' Guide</em>
		Ruby is a language designed for programmer happiness. It enables you to express your business logic clearly and 		succinctly, going from your first idea to working code quickly and confidently.

		Ruby powers the Rails framework, which backs some of the most high-traffic sites on the web. Go deep into Ruby with
	 this book and you’ll unlock Rails’ power to build amazing things.

		This book contains a comprehensive Ruby tutorial starting with the basics of Ruby through its logic, its object 		model, and all the way to its most advanced metaprogramming capabilities. Ruby’s standard library contains dozens 	of useful classes; The Pickaxe Book guides you to the most valuable features. You’ll discover the most important tools in Ruby’s extensive ecosystem, including testing, project management, web development, documentation, and 	much more. This updated edition includes all the new and changed syntax and semantics introduced through Ruby 4.0.

		Ruby is a fully object-oriented language. The combination of the power of a pure object-oriented language with the
	 convenience of a scripting language makes Ruby a favorite tool of programmers who want to get things done quickly and
	 cleanly. Wherever you are in your Ruby knowledge, Programming Ruby is your complete guide to fully realizing the 		power of Ruby.
		</p>),
		price: 43.95)

product.image.attach(io: File.open(Rails.root.join('db', 'images', 'ruby4-cover.jpg')), filename: 'ruby4-cover.jpg')

product.save!

product = Product.create(title: 'Agile Web Development with Rails 8 ',
	description:
		%(<p>
		The eighth major release of Rails focuses on the ability to produce production-ready applications. It achieves this while building upon and retaining the ability to produce fantastic user experiences, and achieves all the benefits of single-page applications at a fraction of the complexity. Rails 8 introduces Kamal 2, Thruster, new database adapters, replaces the asset pipeline, and adds a new authentication generator. The result is a toolkit so powerful that it allows a single individual to create modern applications upon which they can build a competitive business—the way it used to be.
		</p>),
		price: 39.95)

product.image.attach(io: File.open(Rails.root.join('db', 'images', 'rails8-cover.jpg')), filename: 'rails8-cover.jpg')

product.save!

product = Product.create(title: 'Eloquent Ruby',
	description:
		%(<p>
		<em>Second Edition</em>
		Write better, clearer, more focused Ruby code by becoming truly fluent in the language. To express yourself eloquently in any language, you need to go beyond its vocabulary and syntax. Ruby is an easy programming language to learn, but to gain the fluency needed to write great Ruby code, you need to break old habits. Start thinking about code the way experienced Ruby programmers do. Grok how they solve problems. Dig below the what to the why of Ruby conventions. Thoroughly updated to reflect modern Ruby usage and with new chapters covering pattern matching and concurrency, Eloquent Ruby, Second Edition will help you take advantage of the power and flexibility of the Ruby programming language.
		</p>),
	price: 35.95)

product.image.attach(io: File.open(Rails.root.join('db', 'images', 'eloquent-ruby2-cover.jpg')), filename: 'eloquent-ruby2-cover.jpg')

product.save!

product = Product.create(title: 'Rails scales!',
	description:
		%(<p>
		<em>Practical Techniques for Performance and Growth</em>
		Rails doesn’t scale. So say the naysayers. They’re wrong. Ruby on Rails runs some of the biggest sites in the world, impacting the lives of millions of users while efficiently crunching petabytes of data. This book reveals how they do it, and how you can apply the same techniques to your applications. Optimize everything necessary to make an application function at scale: monitoring, product design, Ruby code, software architecture, database access, caching, and more. Even if your app may never have millions of users, you reduce the costs of hosting and maintaining it.
		<p>),
	price: 30.95)

product.image.attach(io: File.open(Rails.root.join('db', 'images', 'rails-scales-cover.jpg')), filename: 'rails-scales-cover.jpg')

product.save!

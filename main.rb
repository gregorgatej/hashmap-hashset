require_relative "./lib/hashmap"
require_relative "./lib/hashset"

test = HashMap.new

test.set("apple", "red")
test.set("banana", "yellow")
test.set("carrot", "orange")
test.set("dog", "brown")
test.set("elephant", "gray")
test.set("frog", "green")
test.set("grape", "purple")
test.set("hat", "black")
test.set("ice cream", "white")
test.set("jacket", "blue")
test.set("kite", "pink")
test.set("lion", "golden")

p test.capacity
p test.length

test.set("hat", "ruby")
test.set("grape", "violet")

p test.capacity
p test.length

test.set("moon", "silver")

p test.capacity
p test.length

p test.set("gorgonzola", "weirdly green")
p test.get("ice cream")
p test.get("gorgonzola")
p test.set("gorgonzola", "appetizingly colored")
p test.get("gorgonzola")
p test.has?("elephant")
p test.length
p test.remove("gorgonzola")
p test.length
p test.keys
p test.values
p test.entries
p test.clear
p test.entries

test = HashSet.new

test.set('apple')
test.set('banana')
test.set('carrot')
test.set('dog')
test.set('elephant')
test.set('frog')
test.set('grape')
test.set('hat')
test.set('ice cream')
test.set('jacket')
test.set('kite')
test.set('lion')

p test.capacity
p test.length

test.set("hat")
test.set("grape")

p test.capacity
p test.length

test.set("moon")

p test.capacity
p test.length

p test.set("gorgonzola")
p test.get("ice cream")
p test.get("gorgonzola")
p test.set("gorgonzola")
p test.get("gorgonzola")
p test.has?("elephant")
p test.length
p test.remove("gorgonzola")
p test.length
p test.keys
p test.clear
p test.keys

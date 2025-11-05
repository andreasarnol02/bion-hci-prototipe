# ProjectScheduler - Quick Start Guide

## 🚀 Get Started in 30 Seconds

### 1. Open Rails Console
```bash
./bin/rails console
```

### 2. Create a Scheduler
```ruby
scheduler = ProjectScheduler.new
```

### 3. Add Tasks
```ruby
scheduler.add_task("Design")
scheduler.add_task("Development")
scheduler.add_task("Testing")
scheduler.add_task("Deployment")
```

### 4. Add Dependencies
```ruby
scheduler.add_dependency("Design", "Development")
scheduler.add_dependency("Development", "Testing")
scheduler.add_dependency("Testing", "Deployment")
```

### 5. Get Task Order
```ruby
scheduler.get_task_order
# => ["Design", "Development", "Testing", "Deployment"]
```

## 🎯 Common Use Cases

### Use Case 1: House Painting
```ruby
scheduler = ProjectScheduler.new

# Add tasks
scheduler.add_task("Membersihkan Dinding")
scheduler.add_task("Mengecat Dinding")
scheduler.add_task("Membeli Cat")

# Add dependencies
scheduler.add_dependency("Membersihkan Dinding", "Mengecat Dinding")
scheduler.add_dependency("Membeli Cat", "Mengecat Dinding")

# Get order
puts scheduler.get_task_order.inspect
# => ["Membersihkan Dinding", "Membeli Cat", "Mengecat Dinding"]
```

### Use Case 2: Software Project
```ruby
scheduler = ProjectScheduler.new

# Add all tasks
["Design", "Backend", "Frontend", "Testing", "Deployment"].each do |task|
  scheduler.add_task(task)
end

# Add dependencies
scheduler.add_dependency("Design", "Backend")
scheduler.add_dependency("Design", "Frontend")
scheduler.add_dependency("Backend", "Testing")
scheduler.add_dependency("Frontend", "Testing")
scheduler.add_dependency("Testing", "Deployment")

# Get order
puts scheduler.get_task_order.inspect
# => ["Design", "Backend", "Frontend", "Testing", "Deployment"]
```

### Use Case 3: Detect Circular Dependencies
```ruby
scheduler = ProjectScheduler.new

scheduler.add_task("Task A")
scheduler.add_task("Task B")
scheduler.add_task("Task C")

# Create a cycle
scheduler.add_dependency("Task A", "Task B")
scheduler.add_dependency("Task B", "Task C")
scheduler.add_dependency("Task C", "Task A")  # Cycle!

# Check for cycle
order = scheduler.get_task_order
if order.empty?
  puts "❌ Cannot schedule: Circular dependency detected!"
else
  puts "✅ Valid order: #{order.inspect}"
end
# => ❌ Cannot schedule: Circular dependency detected!
```

## 📝 API Reference

### Methods

#### `initialize`
Creates a new ProjectScheduler instance.
```ruby
scheduler = ProjectScheduler.new
```

#### `add_task(task)`
Adds a task to the project.
- **Parameter**: `task` (String) - Task name
- **Returns**: nil
```ruby
scheduler.add_task("My Task")
```

#### `add_dependency(prerequisite_task, dependent_task)`
Adds a dependency relationship.
- **Parameters**: 
  - `prerequisite_task` (String) - Must complete first
  - `dependent_task` (String) - Depends on prerequisite
- **Returns**: nil
```ruby
scheduler.add_dependency("Task A", "Task B")
# Task A must complete before Task B
```

#### `get_task_order`
Returns a valid execution order.
- **Returns**: 
  - `Array<String>` - Valid task order
  - `[]` - Empty array if cycle detected
```ruby
order = scheduler.get_task_order
```

## 🧪 Testing

### Run All Tests
```bash
ruby test_project_scheduler.rb
```

### Run Specific Test in Console
```ruby
# Test 1: Basic ordering
scheduler = ProjectScheduler.new
scheduler.add_task("A")
scheduler.add_task("B")
scheduler.add_dependency("A", "B")
scheduler.get_task_order  # => ["A", "B"]

# Test 2: Cycle detection
scheduler2 = ProjectScheduler.new
scheduler2.add_task("X")
scheduler2.add_task("Y")
scheduler2.add_dependency("X", "Y")
scheduler2.add_dependency("Y", "X")
scheduler2.get_task_order  # => []
```

## 💡 Tips & Tricks

### Tip 1: Check for Cycles Before Processing
```ruby
order = scheduler.get_task_order
if order.empty?
  puts "Error: Cannot schedule due to circular dependencies"
  # Handle error...
else
  # Process tasks in order...
  order.each do |task|
    puts "Processing: #{task}"
  end
end
```

### Tip 2: Visualize Dependencies
```ruby
scheduler.graph.each do |task, dependents|
  puts "#{task} → #{dependents.join(', ')}"
end
```

### Tip 3: Count Tasks
```ruby
puts "Total tasks: #{scheduler.tasks.size}"
```

## 🔍 Debugging

### View Current Graph
```ruby
scheduler.graph
# => {"Task A"=>["Task B"], "Task B"=>["Task C"], "Task C"=>[]}
```

### View All Tasks
```ruby
scheduler.tasks
# => #<Set: {"Task A", "Task B", "Task C"}>
```

### Check if Task Exists
```ruby
scheduler.tasks.include?("Task A")  # => true
```

## 📚 More Information

- **Full Documentation**: See `PROJECT_SCHEDULER_README.md`
- **Algorithm Details**: See `ALGORITHM_EXPLANATION.md`
- **Verification Guide**: See `VERIFICATION_GUIDE.md`
- **Summary**: See `PROJECT_SCHEDULER_SUMMARY.md`

## ❓ FAQ

**Q: What happens if I add the same dependency twice?**  
A: It will be added twice to the adjacency list, but won't affect the result.

**Q: Can I have multiple valid orderings?**  
A: Yes! If tasks are independent, any order is valid. The algorithm returns one valid order.

**Q: What if I have no dependencies?**  
A: All tasks are independent, so any order is valid.

**Q: How do I know if there's a cycle?**  
A: `get_task_order` returns an empty array `[]` when a cycle is detected.

**Q: Can I use this in production?**  
A: Yes! The implementation is efficient (O(V+E)) and handles all edge cases.

## 🎓 Learn More

Try these exercises:

1. Create a course prerequisite scheduler
2. Build a build system dependency resolver
3. Model a recipe with ingredient preparation steps
4. Schedule database migration dependencies

Happy scheduling! 🚀

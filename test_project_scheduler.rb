#!/usr/bin/env ruby
# Demo script to test ProjectScheduler functionality

require_relative 'app/models/project_scheduler'
require 'set'

def print_test_header(test_name)
  puts "\n" + "=" * 60
  puts test_name
  puts "=" * 60
end

def print_result(scheduler, description)
  puts "\n#{description}"
  order = scheduler.get_task_order
  if order.empty?
    puts "Result: [] (Cycle detected or no tasks)"
  else
    puts "Result: #{order.inspect}"
  end
end

# Test 1: Basic valid task ordering
print_test_header("Test 1: Basic House Painting Project")
scheduler1 = ProjectScheduler.new
scheduler1.add_task("Membersihkan Dinding")
scheduler1.add_task("Mengecat Dinding")
scheduler1.add_task("Membeli Cat")
scheduler1.add_dependency("Membersihkan Dinding", "Mengecat Dinding")
scheduler1.add_dependency("Membeli Cat", "Mengecat Dinding")
print_result(scheduler1, "Tasks: Clean Wall -> Paint Wall, Buy Paint -> Paint Wall")

# Test 2: More complex dependencies
print_test_header("Test 2: Software Development Project")
scheduler2 = ProjectScheduler.new
scheduler2.add_task("Design")
scheduler2.add_task("Backend Development")
scheduler2.add_task("Frontend Development")
scheduler2.add_task("Testing")
scheduler2.add_task("Deployment")
scheduler2.add_dependency("Design", "Backend Development")
scheduler2.add_dependency("Design", "Frontend Development")
scheduler2.add_dependency("Backend Development", "Testing")
scheduler2.add_dependency("Frontend Development", "Testing")
scheduler2.add_dependency("Testing", "Deployment")
print_result(scheduler2, "Complex project with multiple dependencies")

# Test 3: Cycle detection - Simple cycle
print_test_header("Test 3: Cycle Detection - Simple Cycle")
scheduler3 = ProjectScheduler.new
scheduler3.add_task("Task A")
scheduler3.add_task("Task B")
scheduler3.add_dependency("Task A", "Task B")
scheduler3.add_dependency("Task B", "Task A")
print_result(scheduler3, "A depends on B, B depends on A (should detect cycle)")

# Test 4: Cycle detection - Complex cycle
print_test_header("Test 4: Cycle Detection - Complex Cycle")
scheduler4 = ProjectScheduler.new
scheduler4.add_task("Task A")
scheduler4.add_task("Task B")
scheduler4.add_task("Task C")
scheduler4.add_task("Task D")
scheduler4.add_dependency("Task A", "Task B")
scheduler4.add_dependency("Task B", "Task C")
scheduler4.add_dependency("Task C", "Task D")
scheduler4.add_dependency("Task D", "Task A")
print_result(scheduler4, "A->B->C->D->A (circular dependency)")

# Test 5: Single task with no dependencies
print_test_header("Test 5: Single Task")
scheduler5 = ProjectScheduler.new
scheduler5.add_task("Single Task")
print_result(scheduler5, "Only one task with no dependencies")

# Test 6: Multiple independent tasks
print_test_header("Test 6: Independent Tasks")
scheduler6 = ProjectScheduler.new
scheduler6.add_task("Task 1")
scheduler6.add_task("Task 2")
scheduler6.add_task("Task 3")
print_result(scheduler6, "Three independent tasks (any order is valid)")

# Test 7: Linear chain
print_test_header("Test 7: Linear Chain")
scheduler7 = ProjectScheduler.new
scheduler7.add_task("Step 1")
scheduler7.add_task("Step 2")
scheduler7.add_task("Step 3")
scheduler7.add_task("Step 4")
scheduler7.add_dependency("Step 1", "Step 2")
scheduler7.add_dependency("Step 2", "Step 3")
scheduler7.add_dependency("Step 3", "Step 4")
print_result(scheduler7, "Linear chain: 1->2->3->4")

# Test 8: Real-world example - Building Construction
print_test_header("Test 8: Building Construction Project")
scheduler8 = ProjectScheduler.new
tasks = [
  "Persiapan Lahan",
  "Pondasi",
  "Struktur Bangunan",
  "Atap",
  "Instalasi Listrik",
  "Instalasi Air",
  "Finishing Interior",
  "Cat Eksterior"
]
tasks.each { |task| scheduler8.add_task(task) }

scheduler8.add_dependency("Persiapan Lahan", "Pondasi")
scheduler8.add_dependency("Pondasi", "Struktur Bangunan")
scheduler8.add_dependency("Struktur Bangunan", "Atap")
scheduler8.add_dependency("Struktur Bangunan", "Instalasi Listrik")
scheduler8.add_dependency("Struktur Bangunan", "Instalasi Air")
scheduler8.add_dependency("Atap", "Cat Eksterior")
scheduler8.add_dependency("Instalasi Listrik", "Finishing Interior")
scheduler8.add_dependency("Instalasi Air", "Finishing Interior")

print_result(scheduler8, "Complex construction project with parallel tasks")

puts "\n" + "=" * 60
puts "All tests completed!"
puts "=" * 60

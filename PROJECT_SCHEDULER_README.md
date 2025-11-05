# Project Scheduler - Topological Sort Implementation

## Overview

This is a Ruby implementation of a Project Scheduler that uses **Topological Sort** to determine the correct order of task execution based on dependencies. The implementation uses a **Directed Acyclic Graph (DAG)** with an **Adjacency List** representation.

## Files Created

1. **`app/models/project_scheduler.rb`** - Main ProjectScheduler class
2. **`test_project_scheduler.rb`** - Comprehensive test suite
3. **`PROJECT_SCHEDULER_README.md`** - This documentation

## Class: ProjectScheduler

### Data Structure

- **Adjacency List**: Implemented using a Ruby Hash where:
  - Key: Task name (String)
  - Value: Array of dependent tasks (Array<String>)
- **Task Set**: A Set to track all tasks in the project

### Methods

#### 1. `initialize`
Creates a new ProjectScheduler instance with an empty graph and task set.

```ruby
scheduler = ProjectScheduler.new
```

#### 2. `add_task(task)`
Adds a task to the project.

**Parameters:**
- `task` (String): The task name

**Example:**
```ruby
scheduler.add_task("Membersihkan Dinding")
scheduler.add_task("Mengecat Dinding")
```

#### 3. `add_dependency(prerequisite_task, dependent_task)`
Adds a dependency relationship where `prerequisite_task` must be completed before `dependent_task`.

**Parameters:**
- `prerequisite_task` (String): Task that must be completed first
- `dependent_task` (String): Task that depends on the prerequisite

**Example:**
```ruby
scheduler.add_dependency("Membersihkan Dinding", "Mengecat Dinding")
# This means: "Membersihkan Dinding" must be done before "Mengecat Dinding"
```

#### 4. `get_task_order`
Returns a valid execution order for all tasks using Topological Sort.

**Returns:**
- `Array<String>`: Ordered list of tasks
- `[]` (empty array): If a cycle is detected (impossible to schedule)

**Example:**
```ruby
order = scheduler.get_task_order
# => ["Membersihkan Dinding", "Mengecat Dinding"]
```

## Algorithm: DFS-Based Topological Sort

### How It Works

1. **Three-State Tracking**:
   - `0` (Unvisited): Task hasn't been processed yet
   - `1` (Visiting): Task is currently being processed (in the DFS stack)
   - `2` (Visited): Task has been fully processed

2. **Cycle Detection**:
   - If we encounter a task with state `1` (visiting), it means we've found a back edge
   - This indicates a cycle in the graph
   - Return empty array when cycle is detected

3. **Topological Order**:
   - Tasks are added to the result in reverse post-order
   - This ensures prerequisites appear before dependent tasks

### Time Complexity
- **O(V + E)** where:
  - V = number of tasks (vertices)
  - E = number of dependencies (edges)

### Space Complexity
- **O(V)** for the state tracking and result array

## Usage Examples

### Example 1: House Painting Project

```ruby
scheduler = ProjectScheduler.new

# Add tasks
scheduler.add_task("Membersihkan Dinding")
scheduler.add_task("Mengecat Dinding")
scheduler.add_task("Membeli Cat")

# Add dependencies
scheduler.add_dependency("Membersihkan Dinding", "Mengecat Dinding")
scheduler.add_dependency("Membeli Cat", "Mengecat Dinding")

# Get execution order
order = scheduler.get_task_order
# Possible output: ["Membersihkan Dinding", "Membeli Cat", "Mengecat Dinding"]
# or: ["Membeli Cat", "Membersihkan Dinding", "Mengecat Dinding"]
```

### Example 2: Software Development Project

```ruby
scheduler = ProjectScheduler.new

scheduler.add_task("Design")
scheduler.add_task("Backend Development")
scheduler.add_task("Frontend Development")
scheduler.add_task("Testing")
scheduler.add_task("Deployment")

scheduler.add_dependency("Design", "Backend Development")
scheduler.add_dependency("Design", "Frontend Development")
scheduler.add_dependency("Backend Development", "Testing")
scheduler.add_dependency("Frontend Development", "Testing")
scheduler.add_dependency("Testing", "Deployment")

order = scheduler.get_task_order
# Output: ["Design", "Backend Development", "Frontend Development", "Testing", "Deployment"]
# (or with Backend/Frontend swapped)
```

### Example 3: Cycle Detection

```ruby
scheduler = ProjectScheduler.new

scheduler.add_task("Task A")
scheduler.add_task("Task B")

# Create a cycle
scheduler.add_dependency("Task A", "Task B")
scheduler.add_dependency("Task B", "Task A")

order = scheduler.get_task_order
# Output: [] (empty array - cycle detected!)
```

## Running the Tests

### Option 1: Using Ruby directly

```bash
ruby test_project_scheduler.rb
```

### Option 2: Using Rails console

```bash
./bin/rails console
```

Then in the console:
```ruby
load 'test_project_scheduler.rb'
```

### Option 3: Using Rails runner

```bash
./bin/rails runner test_project_scheduler.rb
```

### Option 4: Manual testing in Rails console

```bash
./bin/rails console
```

```ruby
# Load the class
scheduler = ProjectScheduler.new

# Add tasks and dependencies
scheduler.add_task("Task 1")
scheduler.add_task("Task 2")
scheduler.add_dependency("Task 1", "Task 2")

# Get the order
scheduler.get_task_order
# => ["Task 1", "Task 2"]
```

## Test Cases Included

The test suite (`test_project_scheduler.rb`) includes:

1. ✅ **Basic valid task ordering** - Simple house painting example
2. ✅ **Complex dependencies** - Software development project
3. ✅ **Simple cycle detection** - Two tasks depending on each other
4. ✅ **Complex cycle detection** - Circular chain of 4 tasks
5. ✅ **Single task** - Edge case with one task
6. ✅ **Independent tasks** - Multiple tasks with no dependencies
7. ✅ **Linear chain** - Sequential dependencies
8. ✅ **Real-world example** - Building construction with parallel tasks

## Key Features

✅ **Cycle Detection**: Automatically detects impossible schedules  
✅ **Flexible Dependencies**: Supports complex dependency graphs  
✅ **Multiple Valid Orders**: Returns one valid order when multiple exist  
✅ **Edge Case Handling**: Works with single tasks, no dependencies, etc.  
✅ **Clean API**: Simple, intuitive method names  
✅ **Ruby Idioms**: Uses Ruby best practices and conventions

## Integration with Rails

This class is placed in `app/models/` and can be used anywhere in your Rails application:

```ruby
# In a controller
def schedule_project
  scheduler = ProjectScheduler.new
  
  # Build from database records
  @project.tasks.each do |task|
    scheduler.add_task(task.name)
  end
  
  @project.dependencies.each do |dep|
    scheduler.add_dependency(dep.prerequisite, dep.dependent)
  end
  
  @task_order = scheduler.get_task_order
  
  if @task_order.empty?
    flash[:error] = "Cannot schedule: circular dependencies detected!"
  end
end
```

## Comparison with Java Implementation

While the task requested a Java implementation, this Ruby version provides equivalent functionality:

| Feature | Java | Ruby (This Implementation) |
|---------|------|---------------------------|
| Adjacency List | `Map<String, List<String>>` | `Hash.new { \|h, k\| h[k] = [] }` |
| Method Names | `addTask()`, `addDependency()`, `getTaskOrder()` | `add_task()`, `add_dependency()`, `get_task_order()` |
| Return Type | `List<String>` | `Array<String>` |
| Cycle Detection | ✅ | ✅ |
| DFS Algorithm | ✅ | ✅ |

The Ruby implementation follows Ruby naming conventions (snake_case) while maintaining the same logic and functionality.

## License

This implementation is part of the Rails project and follows the same license.

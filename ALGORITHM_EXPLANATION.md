# Topological Sort Algorithm - Detailed Explanation

## What is Topological Sort?

Topological Sort is an algorithm for ordering vertices in a **Directed Acyclic Graph (DAG)** such that for every directed edge from vertex A to vertex B, A comes before B in the ordering.

### Real-World Analogy
Think of getting dressed in the morning:
- You must put on socks **before** shoes
- You must put on underwear **before** pants
- You must put on pants **before** belt

Topological sort finds a valid order: underwear → pants → belt → socks → shoes

## Our Implementation: DFS-Based Approach

### Why DFS?
Depth-First Search naturally explores dependencies deeply before backtracking, which aligns perfectly with task scheduling.

### The Three States

Our algorithm uses three states to track each task:

| State | Value | Meaning | Color (if visualized) |
|-------|-------|---------|----------------------|
| Unvisited | 0 | Not yet explored | White |
| Visiting | 1 | Currently in DFS stack | Gray |
| Visited | 2 | Fully processed | Black |

### Cycle Detection

**Key Insight**: If we encounter a task that is currently "Visiting" (state = 1), we've found a **back edge**, which means there's a cycle!

```
A (visiting) → B (visiting) → C (visiting) → A (visiting)
                                              ↑
                                         Back edge!
```

## Step-by-Step Example

### Example 1: Valid Schedule (No Cycle)

**Tasks and Dependencies:**
```
A → B
A → C
B → D
C → D
```

**Visual Graph:**
```
    A
   / \
  B   C
   \ /
    D
```

**Algorithm Execution:**

```
Initial State:
  state = {A: 0, B: 0, C: 0, D: 0}
  result = []
  has_cycle = false

Step 1: Start DFS from A
  state[A] = 1 (visiting)
  
Step 2: Visit B (from A)
  state[B] = 1 (visiting)
  
Step 3: Visit D (from B)
  state[D] = 1 (visiting)
  No more dependencies for D
  state[D] = 2 (visited)
  result = [D]  ← Add D to front
  
Step 4: Back to B
  state[B] = 2 (visited)
  result = [B, D]  ← Add B to front
  
Step 5: Back to A, now visit C
  state[C] = 1 (visiting)
  
Step 6: Visit D (from C)
  D already visited (state[D] = 2), skip
  
Step 7: Back to C
  state[C] = 2 (visited)
  result = [C, B, D]  ← Add C to front
  
Step 8: Back to A
  state[A] = 2 (visited)
  result = [A, C, B, D]  ← Add A to front

Final Result: [A, C, B, D]
```

**Valid Order**: A → C → B → D ✓
- A comes before B and C ✓
- B and C come before D ✓

### Example 2: Cycle Detection

**Tasks and Dependencies:**
```
A → B
B → C
C → A  ← Creates cycle!
```

**Visual Graph:**
```
A → B → C
↑       ↓
└───────┘
```

**Algorithm Execution:**

```
Initial State:
  state = {A: 0, B: 0, C: 0}
  result = []
  has_cycle = false

Step 1: Start DFS from A
  state[A] = 1 (visiting)
  
Step 2: Visit B (from A)
  state[B] = 1 (visiting)
  
Step 3: Visit C (from B)
  state[C] = 1 (visiting)
  
Step 4: Visit A (from C)
  state[A] = 1 (visiting)  ← Already visiting!
  
  🚨 CYCLE DETECTED! 🚨
  has_cycle = true
  
Final Result: []  ← Empty array indicates cycle
```

## Code Walkthrough

### The DFS Lambda Function

```ruby
dfs = lambda do |task|
  return if has_cycle  # Stop if cycle already found
  
  # Cycle detection: if we're visiting a node we're already visiting
  if state[task] == 1
    has_cycle = true
    return
  end
  
  return if state[task] == 2  # Already fully processed
  
  state[task] = 1  # Mark as currently visiting
  
  # Recursively visit all dependent tasks
  @graph[task].each do |dependent|
    dfs.call(dependent)
  end
  
  state[task] = 2  # Mark as fully processed
  result.unshift(task)  # Add to FRONT of result
end
```

### Why `unshift` (Add to Front)?

We add tasks to the **front** of the result because:
1. We process dependencies **before** the task itself
2. When we finish a task, all its dependencies are already in the result
3. Adding to front ensures the task comes **after** its dependencies

**Example:**
```
Processing order: D → B → C → A
Result building:  [D] → [B,D] → [C,B,D] → [A,C,B,D]
```

## Complexity Analysis

### Time Complexity: O(V + E)
- **V** = number of vertices (tasks)
- **E** = number of edges (dependencies)
- We visit each vertex once: O(V)
- We examine each edge once: O(E)
- Total: O(V + E)

### Space Complexity: O(V)
- State hash: O(V)
- Result array: O(V)
- Recursion stack (worst case): O(V)
- Total: O(V)

## Common Pitfalls and Solutions

### Pitfall 1: Adding to End Instead of Front
❌ **Wrong:**
```ruby
result.push(task)  # Adds to end
```

✅ **Correct:**
```ruby
result.unshift(task)  # Adds to front
```

### Pitfall 2: Not Checking All Tasks
Some tasks might not be reachable from the first task!

✅ **Solution:**
```ruby
@tasks.each do |task|
  dfs.call(task) if state[task] == 0
end
```

### Pitfall 3: Missing Cycle Detection
Without cycle detection, the algorithm would infinite loop!

✅ **Solution:**
```ruby
if state[task] == 1  # Currently visiting
  has_cycle = true
  return
end
```

## Real-World Applications

1. **Build Systems**: Compile files in correct order (Make, Gradle, Maven)
2. **Package Managers**: Install dependencies before packages (npm, pip, apt)
3. **Course Prerequisites**: Take courses in valid order
4. **Task Scheduling**: Execute tasks respecting dependencies
5. **Spreadsheet Formulas**: Calculate cells in correct order

## Testing Your Understanding

### Question 1: What's the output?
```
Tasks: A, B, C, D
Dependencies: A→B, B→C, C→D
```

<details>
<summary>Answer</summary>
[A, B, C, D] - Linear chain, only one valid order
</details>

### Question 2: What's the output?
```
Tasks: A, B, C
Dependencies: A→C, B→C
```

<details>
<summary>Answer</summary>
[A, B, C] or [B, A, C] - Both valid since A and B are independent
</details>

### Question 3: What's the output?
```
Tasks: A, B, C, D
Dependencies: A→B, B→C, C→D, D→B
```

<details>
<summary>Answer</summary>
[] - Cycle detected (B→C→D→B)
</details>

## Visualization Tools

To visualize the algorithm:

1. **Draw the graph** with tasks as circles and dependencies as arrows
2. **Color nodes** as you process them:
   - White (unvisited) → Gray (visiting) → Black (visited)
3. **Watch for gray-to-gray edges** - these are cycles!

## Summary

✅ **DFS-based** topological sort  
✅ **Three-state tracking** for cycle detection  
✅ **O(V + E)** time complexity  
✅ **Returns empty array** on cycle  
✅ **Handles all edge cases** (single task, no deps, etc.)  

The algorithm is elegant, efficient, and handles all real-world scenarios!

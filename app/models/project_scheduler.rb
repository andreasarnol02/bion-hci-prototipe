# ProjectScheduler class for managing task dependencies and scheduling
# Uses topological sort to determine valid task execution order
class ProjectScheduler
  def initialize
    # Adjacency list representation: task -> list of dependent tasks
    @graph = Hash.new { |h, k| h[k] = [] }
    # Set to track all tasks
    @tasks = Set.new
  end

  # Adds a task to the project
  # @param task [String] the task name
  def add_task(task)
    @tasks.add(task)
    # Ensure task exists in graph even if it has no dependencies
    @graph[task] ||= []
  end

  # Adds a dependency between tasks
  # @param prerequisite_task [String] task that must be completed first
  # @param dependent_task [String] task that depends on prerequisite_task
  def add_dependency(prerequisite_task, dependent_task)
    # Ensure both tasks are tracked
    add_task(prerequisite_task)
    add_task(dependent_task)
    # Add edge from prerequisite to dependent
    @graph[prerequisite_task] << dependent_task
  end

  # Returns a valid task execution order using topological sort
  # @return [Array<String>] ordered list of tasks, or empty array if cycle exists
  def get_task_order
    # State tracking: 0 = unvisited, 1 = visiting, 2 = visited
    state = Hash.new(0)
    result = []
    has_cycle = false

    # DFS helper method
    dfs = lambda do |task|
      return if has_cycle

      if state[task] == 1
        # Currently visiting this node - cycle detected!
        has_cycle = true
        return
      end

      return if state[task] == 2 # Already visited

      # Mark as visiting
      state[task] = 1

      # Visit all dependent tasks
      @graph[task].each do |dependent|
        dfs.call(dependent)
      end

      # Mark as visited and add to result
      state[task] = 2
      result.unshift(task) # Add to front for correct topological order
    end

    # Process all tasks
    @tasks.each do |task|
      dfs.call(task) if state[task] == 0
    end

    # Return empty array if cycle detected, otherwise return the order
    has_cycle ? [] : result
  end

  # Returns the current graph structure (for debugging)
  def graph
    @graph
  end

  # Returns all tasks
  def tasks
    @tasks
  end
end

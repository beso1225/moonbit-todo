// Whitebox tests run within the package scope.
// Use them to validate internal helpers or invariants.
// Keep them focused; public behavior belongs in `_test.mbt`.

///|
test "json_to_tasks converts valid JSON array to TodoItem array" {
  let json_str = "[{\"id\":\"1\",\"description\":\"Buy milk\",\"completed\":false},{\"id\":\"2\",\"description\":\"Write code\",\"completed\":true}]"
  let json = @json.parse(json_str)
  let tasks = json_to_tasks(json)
  assert_eq(tasks.length(), 2)
  inspect(
    tasks,
    content=(
      #|[{id: "1", description: "Buy milk", completed: false}, {id: "2", description: "Write code", completed: true}]
    ),
  )
}

///|
test "json_to_tasks returns empty array for empty JSON array" {
  let json = @json.parse("[]")
  let tasks = json_to_tasks(json)
  assert_eq(tasks.length(), 0)
}

///|
test "tasks_to_json converts TodoItem array to correct JSON string" {
  let tasks = [
    { id: "1", description: "Test task 1", completed: false },
    { id: "2", description: "Test task 2", completed: true },
  ]
  let json_str = tasks_to_json(tasks)

  inspect(
    json_str,
    content=(
      #|[
      #|  {
      #|    "id": "1",
      #|    "description": "Test task 1",
      #|    "completed": false
      #|  },
      #|  {
      #|    "id": "2",
      #|    "description": "Test task 2",
      #|    "completed": true
      #|  }
      #|]
    ),
  )
}

// Blackbox tests run against the package's public API. Use `@todo` to import.
// Prefer high-level behaviors over implementation details.
// Run `moon test` to execute and `moon test --update` to refresh snapshots.

///|
let file_path = "todo_list.json"

///|
fn clear_tasks() -> Unit {
  @fs.write_string_to_file(file_path, "[]") catch {
    _ => ()
  }
}

///|
test "add_task creates multiple tasks with unique IDs" (t : @test.Test) {
  clear_tasks()
  let _ = add_task("First task")
  let _ = add_task("Second task")
  let content = @fs.read_file_to_string(file_path)
  let json = @json.parse(content)

  t.write(json)
  t.snapshot(filename="add_task_multiple_tasks_snapshot")
}

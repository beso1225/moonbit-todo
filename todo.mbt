// Main package file for your library code.
// Put public APIs and shared helpers here.
// Keep blocks small and focused for easy refactors.
///|
struct TodoItem {
  id : String
  description : String
  completed : Bool
}

///|
pub fn add_task(description : String) -> Result[String, String] {
  Ok("")
}

///|
pub fn list_tasks() -> Result[String, String] {
  Ok("")
}

///|
pub fn complete_task(task_id : String) -> Result[String, String] {
  Ok("")
}

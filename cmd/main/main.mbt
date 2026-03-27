///|
/// Entry point for the CLI or runnable program in this template.
/// Keep main focused; move logic into the library package.
/// Run with `moon run cmd/main` from the project root.
fn main {
  // get command-line arguments as an array of strings
  let args = @sys.get_cli_args()
  if args.length() < 2 {
    println("Usage: todo <command> [args...]")
    return
  }
  let command = args[1]
  if command == "add" {
    if args.length() < 3 {
      println("Usage: todo add <task>")
      return
    }
    let task = args[2]
    let msg = @todo.add_task(task).or_else(() => "Failed to add task")
    println(msg)
  } else if command == "list" {
    let msg = @todo.list_tasks().or_else(() => "Failed to list tasks")
    println(msg)
  } else if command == "complete" {
    if args.length() < 3 {
      println("Usage: todo complete <task_id>")
      return
    }
    let task_id = args[2]
    let msg = @todo.complete_task(task_id).or_else(() => {
      "Failed to complete task"
    })
    println(msg)
  } else {
    println("Unknown command: \{command}")
  }
}

///|
/// Entry point for the CLI or runnable program in this template.
/// Keep main focused; move logic into the library package.
/// Run with `moon run cmd/main` from the project root.
fn main {
  // get command-line arguments as an array of strings
  let args = @sys.get_cli_args();
  println("the number of arguments is: \{args.length()}")
  // print all arguments
  for i in 0..<args.length() {
    println("arg[\{i}]: \{args[i]}")
  }
}

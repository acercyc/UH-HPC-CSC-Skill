# GDB Debugger Cheat Sheet

## Preparation

To work properly, gdb requires that you include debugging information in your object files. To do so, pass the `-g` flag to gcc or g++ when compiling. E.g.:

`g++ -g -o hello hello.cpp`

If your code is being compiled via make, it may be necessary to either modify the makefile or pass additional CFLAGS (or CXXFLAGS) to ensure the `-g` flag is used. E.g:

`make CXXFLAGS="-g"`

## Using GDB

Start gdb with following commad:

`gdb the-name-of-your-program`

GDB drops you into a prompt. Most commands have abbreviated forms that are often more convenient: `r` for `run`, `b` for `break`, `c` for `continue`, etc.

## Basic Execution

- **`run` (`r`):** Starts the execution of the program. If you need to pass command-line arguments to your program, provide them after `run` (e.g., `run arg1 arg2`).
- **`continue` (`c`):** Resumes execution after the program has stopped at a breakpoint.
- **`next` (`n`):** Executes the current line of code and steps *over* function calls (proceeds to the next line in the current function).
- **`step` (`s`):** Executes the current line of code and steps *into* function calls (if the current line contains a function call, gdb will pause at the first line of that function).
- **`finish`:** Continues execution until the current function returns.
- **`quit` (`q`):** Exits gdb.

## Breakpoints

Breakpoints let you pause execution at specific locations or under certain conditions.

- **`break <function_name>` (`b`)**: Pause execution when the specified function is called.
- **`break <line_number>` (`b`)**: Pause execution at the given line number in the current source file.
- **`break <filename>:<line_number>` (`b`)**: Pause execution at the given line number in the specified file.
- **`info breakpoints` (`info b`)**: List all currently set breakpoints, their status, and their IDs.
- **`delete <breakpoint_id>` (`d`)**: Remove the specified breakpoint.
- **`clear <function_or_line>`**: Remove all breakpoints at the specified location.
- **`disable <breakpoint_id>`**: Temporarily disable a breakpoint.
- **`enable <breakpoint_id>`**: Re-enable a disabled breakpoint.

## Examining State

Once paused, you can inspect the state of your program.

- **`print <variable_or_expression>` (`p`)**: Display the current value of a variable or the result of a valid C/C++ expression.
- **`display <variable_or_expression>`**: Similar to `print`, but evaluates and displays the value automatically every time the program pauses (e.g., after each step).
- **`info locals`**: List all local variables in the current stack frame and their values.
- **`backtrace` (`bt`)**: Show the call stack—the sequence of function calls that led to the current point of execution. Very useful when investigating crashes (segfaults).
- **`frame <frame_number>` (`f`)**: Switch the context to a different stack frame (as listed by `backtrace`) to examine variables in that scope.

## Navigating Source Code

- **`list` (`l`)**: Show a few lines of source code around the current execution point.
- **`list <function_or_line>` (`l`)**: Show source code around the specified location.
- **`layout src`**: Open a simple textual User Interface showing the source code execution. *Use `Ctrl-X A` to toggle TUI mode.*
- **`layout asm`**: Show assembly code.
- **`layout split`**: Show both source and assembly code.

## Advanced TUI usage

Textual user interface makes using GDB much easier compared to standard line based prompt. You can enter or exit TUI mode with command `tui enable` / `tui disable` or using a cheat key `Ctrl-X A`. Sometimes graphics can get somewhat garbled, but command `refresh` (`Ctrl-L`) redraws the screen.

In TUI you can use arrow-keys to scroll current window, thus browsing the source or assembly, but unfortunately not standard input line window. By using the command `focus` you can determine which window is reacting to arrow-keys, but as standard input line window does not scroll, using normal line editing keys goes out of the window. You can get command history using `Ctrl-P` and `Ctrl-N` and use standard emacs editing keys to move back and forward on the command line.

You can customize TUI by adding colors and other features on it. [More information](https://interrupt.memfault.com/blog/advanced-gdb) can be found elsewhere.

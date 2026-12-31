# Keylogger Logs Directory

Store session `.log` files inside `setup/keylogger/Windows/logs/`.

The commit workflow should only report whether a log exists. It must not read or display
keylogger contents, which may contain sensitive keystrokes.

## Scripts

| Script | Purpose |
|---|---|
| `build.ps1` | Compiles `klog_main.cpp` with MSVC if a C++ toolchain is available. |
| `run.ps1` | Starts the compiled logger with the correct working directory. |
| `check.ps1` | Reports build, process, and logging status without changing source files. |

`klog_main.cpp` is source only. Without Visual Studio Build Tools and the C++ workload,
do not claim that the logger is built or logging.

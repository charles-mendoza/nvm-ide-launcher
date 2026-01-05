# Node.js Version & IDE Launcher (Windows)

A small Windows batch script that lets you **switch Node.js versions** and **open your project in an available IDE**, without requiring admin rights.

This is intended for **locked-down workstations** where:
- You don’t have admin permissions
- You can’t install system-wide tools
- You want to avoid using **WSL**
- You still need to switch Node.js versions easily

## Getting Started

1. Download [nvm-noinstall.zip](https://github.com/coreybutler/nvm-windows/releases/)  
2. Extract it and open **Command Prompt**
3. Go to the extracted folder:
   ```bat
   cd C:\path-to-folder\nvm-noinstall
4. Install a Node.js version (example):
   ```bat
   nvm install 18.18.0
6. Verify installation (example):
   ```bat
   cd "%APPDATA%\nvm\v18.18.0"
7. Place nvm.bat in your project folder and run it

## What This Does

- Select a Node.js version installed via **nvm-windows (no-install)**
- Temporarily updates `PATH` for the current session
- Dynamically detects installed IDEs/editors
- Opens your project folder in the selected IDE

## Notes
- No admin rights required
- No system-wide changes
- IDEs are detected automatically (only installed ones appear)

## License
MIT

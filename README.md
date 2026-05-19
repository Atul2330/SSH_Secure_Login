# SSH Secure Login Automation

A Bash-based Linux automation project that configures secure passwordless SSH authentication across multiple Linux distributions. The script automatically detects the system package manager, installs and enables the SSH server if required, generates SSH keys, copies public keys to the target server, and establishes secure SSH login without passwords.

## Features

- Cross-distro support  
  - Ubuntu/Debian  
  - Fedora/RHEL  
  - Arch Linux  

- Automatic SSH server detection and installation  
- SSH service enable/start automation  
- Automatic SSH key generation using `ed25519`  
- Secure passwordless SSH login setup  
- Public key copying using `ssh-copy-id`  
- Interactive user prompts for connection setup  
- Bash-based lightweight automation

## Technologies Used

- Bash Scripting  
- OpenSSH  
- systemd  
- Linux Package Managers (`apt`, `dnf`, `yum`, `pacman`)

## How to Run

Clone the repository
```bash
git clone https://github.com/Atul2330/SSH_Secure_Login.git
```

Move into the project directory
```bash
cd SSH_Secure_Login
```

Give Executable permission to the script:
```bash
chmod +x ssh_secure_login.sh
```

Run the script:
```bash
./ssh_secure_login.sh
```

## Workflow

1. Detect Linux distribution and package manager  
2. Check whether the SSH server is installed  
3. Install and configure the SSH service if missing  
4. Generate SSH keys if they do not exist  
5. Copy the public SSH key to the remote server  
6. Establish secure passwordless SSH login

## Project Goal

The goal of this project is to simplify secure remote Linux server access while demonstrating practical Linux administration, automation, SSH configuration, and Bash scripting skills.

## Skills Demonstrated

- Linux Administration  
- SSH Authentication  
- Bash Automation  
- Service Management with systemd  
- Cross-Distribution Compatibility Handling  
- Secure Remote Access Configuration



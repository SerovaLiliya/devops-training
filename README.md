# DevOps Training

My practical DevOps learning repository.

## About the project

This repository contains practical exercises and Bash scripts created during my DevOps training.

The project focuses on system administration, automation, system monitoring, and version control.

## Technologies

- macOS
- Ubuntu Linux
- Bash
- Git
- GitHub
- Visual Studio Code

## Project structure

```text
devops-training/
├── config/
├── logs/
│   ├── app.log
│   └── system-check.log
├── scripts/
│   ├── backup.sh
│   └── system-check.sh
└── README.md
```

Note: `system-check.log` is generated automatically when the monitoring script runs. Log files are not tracked by Git.

## Scripts

### 1. backup.sh

A Bash script that displays:
- Current date and time
- Current username
- Operating system
- System architecture

Run the script:

```bash
./scripts/backup.sh
```

### 2. system-check.sh

A cross-platform Bash script for basic system diagnostics.

Features:
- Collects system information (hostname, OS, architecture, date and time)
- Displays system uptime
- Checks disk usage
- Monitors available memory
- Displays memory statistics
- Saves execution results to a log file
- Warns when disk usage or available memory reaches configured thresholds

Supported operating systems:
- macOS
- Ubuntu Linux

Run the script:

```bash
./scripts/system-check.sh
```

Log file:

```text
logs/system-check.log
```

## Testing

The `system-check.sh` script was tested on:

| Operating system | Architecture | Result |
|---|---|---|
| macOS | arm64 | Passed |
| Ubuntu Linux | aarch64 | Passed |

## Learning objectives

- Linux and Unix command-line basics
- Bash scripting
- System monitoring and diagnostics
- Git version control
- Working with GitHub repositories
- Basic DevOps tools and workflows

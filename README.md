# Distributed Task Processing System

A distributed computing system implementing a server-worker architecture for parallel task execution using shell scripts.

## Features

- **Distributed Architecture**: Central server coordinates multiple worker nodes
- **Job Submission**: Submit computational tasks to the distributed system
- **Load Balancing**: Server distributes work across available workers
- **Fault Tolerance**: Handles worker failures gracefully

## Architecture

```
                    ┌─────────────┐
                    │   Server    │
                    │  (server.sh)│
                    └──────┬──────┘
                           │
           ┌───────────────┼───────────────┐
           │               │               │
    ┌──────▼──────┐ ┌──────▼──────┐ ┌──────▼──────┐
    │   Worker 1  │ │   Worker 2  │ │   Worker N  │
    │ (worker.sh) │ │ (worker.sh) │ │ (worker.sh) │
    └─────────────┘ └─────────────┘ └─────────────┘
```

## Components

- **server.sh**: Coordinates job distribution and tracks worker status
- **worker.sh**: Executes assigned tasks and reports results
- **submitJob.sh**: Client script for submitting jobs to the system
- **timedCountdown.sh**: Example computational task

## Usage

### Start the Server
```bash
./server.sh
```

### Start Workers
```bash
./worker.sh worker1 &
./worker.sh worker2 &
```

### Submit a Job
```bash
./submitJob.sh my_task.sh
```

## Tech Stack

- Bash Shell Scripting
- Unix Process Management
- Inter-Process Communication
- Network Sockets

## What I Learned

- Distributed systems design principles
- Process coordination and synchronization
- Inter-process communication in Unix
- Shell scripting for system automation
- Fault tolerance strategies

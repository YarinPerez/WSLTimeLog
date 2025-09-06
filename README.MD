# Timestamp Logger

This project demonstrates inter-program communication using two Bash scripts: a Timestamp Writer and a Log Reader. The scripts are designed for a WSL (Windows Subsystem for Linux) Bash environment.

## Project Structure

- `src/timestamp_writer.sh` — Writes timestamps to terminal and `timestamps.log`
- `src/log_reader.sh` — Reads and prints the latest timestamp from `timestamps.log`
- `src/timestamps.log` — Log file created by the writer
- `Documents/` — Contains requirements and task documentation

## Prerequisites

- Windows Subsystem for Linux (WSL) installed
- Bash shell available

## Setup

1. Clone or copy the project files to your WSL environment.
2. Make both scripts executable:
   ```sh
   chmod +x src/timestamp_writer.sh
   chmod +x src/log_reader.sh
   ```

## Running the Programs

### Option 1: Two Terminals

1. **Open two terminal windows.**

2. **In the first terminal, start the Timestamp Writer:**
   ```sh
   cd src
   ./timestamp_writer.sh
   ```

3. **In the second terminal, start the Log Reader:**
   ```sh
   cd src
   ./log_reader.sh
   ```

### Option 2: Same Terminal (Background Execution)

1. **Start the Timestamp Writer in the background:**
   ```sh
   cd src
   ./timestamp_writer.sh &
   ```

2. **Start the Log Reader in the background:**
   ```sh
   ./log_reader.sh &
   ```

3. **View running background jobs:**
   ```sh
   jobs
   ```

4. **To stop the scripts running in the background:**
   - List jobs and note their job numbers (e.g., `[1]`, `[2]`).
   - Kill a job using its job number:
     ```sh
     kill %1
     kill %2
     ```
   - Or, to stop all background jobs:
     ```sh
     kill %1 %2
     ```

## Expected Behavior

- The writer script prints the current timestamp every 10 seconds and appends it to `timestamps.log`.
- The reader script prints the latest timestamp from `timestamps.log` every 7 seconds.
- Both scripts run independently and concurrently.

## Troubleshooting

- If `log_reader.sh` starts before `timestamps.log` exists, it will wait until the file is created.
- To stop either script running in the foreground, press `Ctrl+C` in its terminal window.
- To stop background jobs, use the `kill` command as described above.

## Documentation

See [Documents/Product Requirements Document Timestamp Logger.txt](Documents/Product Requirements Document Timestamp Logger.txt) and [Documents/Program Development Tasks.txt](Documents/Program Development Tasks.txt) for detailed requirements and development steps.
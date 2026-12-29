Concourse CI/CD – Parallel Pipeline Execution Lab
Overview

This lab demonstrates how to install, configure, and use a local Concourse CI/CD environment with Docker Compose. It focuses on understanding parallel job execution through two important pipeline patterns:

Fan-Out: One setup job triggers multiple independent build and test jobs that execute concurrently.
Fan-In: Multiple independent jobs complete before a single downstream job starts, using Concourse's passed constraint.

The lab helps students understand how Concourse manages parallel execution and how parallel pipelines can reduce overall execution time.

Objectives
Install and configure Concourse CI/CD locally using Docker Compose.
Understand Concourse pipeline architecture.
Create and deploy pipelines using the fly CLI.
Implement fan-out and fan-in execution patterns.
Run multiple independent jobs in parallel.
Use the passed constraint to control job dependencies.
Compare sequential and parallel execution times.
Inspect job execution timestamps using the fly CLI.
Technologies Used
Concourse CI/CD – Continuous Integration and Continuous Delivery platform.
Docker – Containerization platform.
Docker Compose – Managing the local Concourse environment.
Fly CLI – Command-line tool for managing Concourse pipelines.
YAML – Pipeline configuration language.
Lab Implementation
1. Environment Setup

Installed and configured a local Concourse CI/CD environment using Docker Compose.

2. Fan-Out Pipeline

Designed a pipeline where one setup job triggers multiple independent build and test jobs.

These jobs execute concurrently instead of waiting for one another.

3. Fan-In Pipeline

Designed another pipeline where multiple independent jobs must finish successfully before a downstream job can execute.

The passed constraint ensures that the downstream job only runs after the required upstream jobs have completed successfully.

4. Execution Time Comparison

Used simulated tasks with sleep commands to compare sequential and parallel execution.

Build timestamps were inspected using the fly CLI to verify that independent jobs execute concurrently.

Key Findings
Concourse supports parallel execution of independent jobs.
Fan-out allows multiple jobs to run simultaneously.
Fan-in coordinates multiple jobs before executing a downstream task.
The passed constraint manages job dependencies.
Parallel execution reduces total pipeline duration.
In a parallel stage, execution time is generally determined by the longest-running job rather than the sum of all job durations.
Learning Outcomes

After completing this lab, students understand:

How to configure a local Concourse CI/CD environment.
How to create and deploy pipelines.
How fan-out and fan-in patterns work.
How to manage dependencies between jobs.
How to verify parallel execution using job timestamps.
How parallel processing improves CI/CD pipeline performance.
Future Improvements

Possible next steps include:

Exploring in_parallel step blocks within a single job.
Adjusting worker resource limits to control concurrent job execution.
Integrating real build and testing tools instead of simulated sleep commands.
Applying parallel execution patterns to production CI/CD workflows.
Optimizing pipeline performance and resource utilization.
Conclusion

This lab provided practical experience with Concourse CI/CD and demonstrated how parallel job execution improves pipeline efficiency. By implementing fan-out and fan-in patterns, students learned how to execute independent jobs concurrently and coordinate their results using job dependencies.

These concepts are valuable for designing faster, more efficient, and scalable CI/CD pipelines in real-world software development environments.

Lab Topic: Concourse CI/CD Parallel Job Execution
Environment: Local Docker Compose Setup
Pipeline Patterns: Fan-Out and Fan-In

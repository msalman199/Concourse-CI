Concourse CI/CD – Pipeline Monitoring & Webhook Notifications
📌 Project Overview

This project demonstrates how to deploy and configure Concourse CI using Docker Compose, create and execute CI/CD pipelines, monitor job execution, and implement automated webhook notifications using a custom Node.js server.

The lab focuses on monitoring successful and failed pipeline executions through the Fly CLI and Concourse Web UI. It also demonstrates how to use on_success and on_failure hooks to send real-time notifications when pipeline jobs complete or fail.

Additionally, a custom health check script is developed to verify container health, API connectivity, and webhook notification delivery.

🎯 Lab Objectives

By completing this lab, you will learn how to:

Deploy Concourse CI using Docker Compose.
Manage Concourse pipelines using the Fly CLI.
Create successful and intentionally failing pipeline jobs.
Monitor pipeline execution through the CLI and Web UI.
Configure on_success and on_failure hooks.
Implement webhook-based notifications.
Build a custom Node.js webhook receiver.
Develop health check scripts for CI/CD monitoring.
Troubleshoot pipeline failures and notification issues.
Clean up Docker containers and volumes.
🛠️ Technologies Used
Technology	Purpose
Concourse CI	CI/CD pipeline automation
Docker	Containerization
Docker Compose	Concourse deployment
Fly CLI	Pipeline management
Node.js	Webhook receiver server
JavaScript	Webhook notification handling
Bash	Health check automation
YAML	Pipeline configuration
Webhooks	Event-driven notifications
🏗️ Project Architecture

The project demonstrates how Concourse CI communicates with a custom Node.js webhook server to deliver pipeline execution notifications.

text
              Developer
                  |
                  v
             Concourse CI
                  |
                  v
             CI/CD Pipeline
                  |
          +-------+-------+
          |               |
          v               v
      Successful       Failed
         Job             Job
          |               |
          v               v
      on_success       on_failure
          |               |
          +-------+-------+
                  |
                  v
             Webhook POST
                  |
                  v
          Node.js Webhook Server
                  |
                  v
          Notification Receiver
                  |
                  v
          Health Check Script
                  |
                  v
          System Status Report

⚙️ Key Features
1. Concourse CI Deployment
Deployed Concourse CI using Docker Compose.
Configured the local CI/CD environment.
Connected to Concourse using the Fly CLI.
Accessed the Concourse Web UI.
2. Pipeline Execution and Monitoring
Created pipelines containing multiple jobs.
Executed successful pipeline jobs.
Created intentionally failing jobs for testing.
Monitored build execution using the Fly CLI.
Inspected pipeline status through the Concourse Web UI.
Reviewed build logs to troubleshoot failures.
3. Webhook Notifications

Implemented automated webhook notifications using Concourse pipeline hooks.

on_success:

Executes when a task or step completes successfully.
Sends a notification to the configured webhook endpoint.

on_failure:

Executes when a task or step fails.
Sends a failure notification to the webhook receiver.

These hooks provide an event-driven notification mechanism for CI/CD pipeline monitoring.

4. Node.js Webhook Receiver

Built a custom Node.js server to receive webhook requests from Concourse.

The receiver handles incoming HTTP POST requests and processes pipeline execution notifications.

This demonstrates how CI/CD systems can communicate with external monitoring and alerting services.

5. Automated Health Checks

Developed a health check script to verify:

Docker container health.
Concourse API availability.
Concourse service connectivity.
Webhook server availability.
Notification delivery.

The health check script provides a practical approach to identifying issues within a CI/CD monitoring environment.

📚 Key Concepts Learned
Concept	Description
Concourse CI	Automation platform for CI/CD pipelines
Docker Compose	Tool for managing multi-container environments
Fly CLI	Command-line interface for Concourse
Pipeline Jobs	Units of work executed by Concourse
Build Logs	Execution details used for troubleshooting
on_success	Executes an action after successful execution
on_failure	Executes an action after failed execution
Webhooks	HTTP-based event notification mechanism
Node.js	JavaScript runtime used to build the webhook receiver
Health Checks	Verify service availability and system health
🚀 How to Run the Project
Step 1: Start Concourse CI

Navigate to your project directory:

bash
cd ~/concourse-lab


Start the Docker Compose environment:

bash
docker compose up -d

Step 2: Connect Using Fly CLI

Log in to your local Concourse instance:

bash
fly -t tutorial login

Step 3: Run the Pipeline

Set your pipeline configuration and execute the pipeline jobs.

Monitor execution using:

bash
fly -t tutorial builds


You can also access the Concourse Web UI to inspect pipeline execution and job status.

Step 4: Start the Webhook Server

Start the custom Node.js webhook receiver using your lab's configured startup script.

Verify that the webhook server is running before triggering notification tests.

Step 5: Test Notifications

Execute both successful and intentionally failing jobs.

Verify that:

Successful jobs trigger the on_success hook.
Failed jobs trigger the on_failure hook.
Webhook requests reach the Node.js receiver.
Notification payloads are processed successfully.
Step 6: Run Health Checks

Execute your health check script to verify container health, API connectivity, and notification delivery.

🧹 Lab Cleanup

After completing the lab, clean up the environment to avoid unnecessary resource usage.

Stop the Webhook Server
bash
kill $(cat ~/concourse-lab/notifications/webhook-server.pid)

Stop and Remove Concourse Containers and Volumes
bash
cd ~/concourse-lab
docker compose down -v


Note: The -v option removes associated Docker volumes and their stored data. Only use it when you no longer need the lab environment or its persistent data.

🔮 Future Improvements

This project can be extended with additional monitoring and alerting capabilities:

Integrate Slack notifications for pipeline events.
Send alerts through email.
Integrate Microsoft Teams webhooks.
Implement Prometheus and Grafana monitoring.
Add automated container recovery mechanisms.
Improve health checks with automatic service recovery.
Store notification logs for troubleshooting.
Implement centralized logging.
Add notification retry mechanisms.
Extend monitoring to production CI/CD environments.
💡 Reflection Questions
1. How would you integrate Slack notifications?

To integrate Slack, the local Node.js webhook receiver could be replaced or extended to forward notifications to a Slack Incoming Webhook URL.

The pipeline hooks would send structured JSON payloads containing information such as:

Pipeline name.
Job name.
Build status.
Build URL.
Error details.

The Slack webhook URL should be stored securely as a Concourse credential rather than hardcoded in the pipeline.

2. Why are build logs more reliable than only watching the Web UI?

Build logs provide detailed information about individual task execution, including:

Command execution results.
Error messages.
Task failures.
Debugging information.
Execution history.

The Web UI provides an overview of pipeline status, while build logs help identify the actual cause of failures.

Therefore, using both the Web UI and build logs provides better monitoring and troubleshooting capabilities.

3. How can the health check script automatically restart failed containers?

The health check script can be extended to detect unhealthy or unavailable containers and initiate a recovery action.

For example, Docker provides container health status that can be checked using:

bash
docker inspect --format='{{.State.Health.Status}}' <container_name>


If a container becomes unhealthy, an automated recovery mechanism can attempt to restart it:

bash
docker restart <container_name>


For production environments, Docker restart policies and proper service monitoring should also be configured to improve availability.

🏁 Conclusion

In this lab, Concourse CI was successfully deployed using Docker Compose, and multiple pipelines were created to demonstrate both successful and intentionally failing job executions.

Pipeline execution was monitored through the Fly CLI and Concourse Web UI, providing practical experience with CI/CD monitoring and troubleshooting.

The lab was further extended by implementing on_success and on_failure hooks that delivered webhook notifications to a custom Node.js receiver. This demonstrated an event-driven notification approach commonly used in production CI/CD monitoring systems.

Finally, a health check script was developed to verify Docker container health, Concourse API connectivity, and webhook notification delivery.

These activities provided hands-on experience with CI/CD automation, webhook integration, Node.js development, Docker management, and infrastructure monitoring.

The knowledge gained from this lab provides a strong foundation for building reliable CI/CD monitoring systems and integrating production alerting platforms such as Slack, email, and Microsoft Teams.

👨‍💻 Author

Concourse CI/CD – Monitoring & Webhook Notifications Lab

A hands-on DevOps project demonstrating CI/CD pipeline monitoring, webhook notifications, Node.js integration, automated health checks, and Docker-based infrastructure management.

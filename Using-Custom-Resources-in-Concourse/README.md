Custom Concourse Resource – Lab Project
📌 Overview

This project demonstrates how to build, test, package, and integrate a custom Concourse resource type from scratch.

The resource follows the standard Concourse resource interface by implementing three main scripts:

check – Checks for new versions of the resource.
in – Retrieves the resource and provides it as an input to a Concourse job.
out – Publishes or updates the resource as an output from a Concourse job.

All three scripts are packaged into a Docker image, which is then used by a Concourse pipeline.

🎯 Objectives

The main objectives of this lab are:

Understand how custom Concourse resource types work.
Implement the check, in, and out scripts.
Package the resource scripts into a Docker image.
Test each script independently using a local test harness.
Publish the Docker image to a local container registry.
Configure a Concourse pipeline to use the custom resource.
Execute a pipeline job and verify its output.
Confirm resource versions in Concourse.
🛠️ Technologies Used
Concourse CI/CD – Pipeline automation and resource management.
Docker – Containerizing the custom resource.
Shell Scripts – Implementing the resource interface.
Local Docker Registry – Storing the custom resource image.
YAML – Defining the Concourse pipeline configuration.
📂 Project Structure
text
custom-concourse-resource/
│
├── check
├── in
├── out
│
├── Dockerfile
│
├── test/
│   ├── test-check.sh
│   ├── test-in.sh
│   └── test-out.sh
│
├── pipeline.yml
│
└── README.md


Note: Adjust the directory structure according to your actual project files.

⚙️ Implementation Steps
1. Create Custom Resource Scripts

Implemented the three scripts required by the Concourse resource interface:

check: Detects available resource versions.
in: Fetches the requested resource version.
out: Handles resource output operations.
2. Build the Docker Image

Created a Dockerfile to package the resource scripts and their required dependencies into a Docker image.

3. Test Scripts Locally

Used a local test harness to validate each script independently.

This helped identify potential issues before integrating the resource into a real Concourse pipeline.

4. Publish Image to Local Registry

Built the Docker image and published it to a local Docker registry so that Concourse could access it.

5. Configure Concourse Pipeline

Updated the pipeline YAML configuration to define and use the custom resource type.

6. Execute and Validate Pipeline

Triggered a Concourse job that consumed the custom resource.

Verified the following:

The pipeline executed successfully.
The job produced the expected output.
The custom resource was recognized by Concourse.
The resource version history appeared correctly in the Concourse interface.
✅ Results

The lab successfully demonstrated the complete lifecycle of a custom Concourse resource.

The following tasks were completed:

Implemented check, in, and out scripts.
Packaged scripts into a Docker image.
Tested scripts independently.
Published the image to a local registry.
Integrated the resource into a Concourse pipeline.
Triggered and executed a pipeline job.
Verified job output and resource version history.
🚀 Future Improvements

The following improvements can make the custom resource more reliable and reusable:

Publish to a Remote Registry: Push the Docker image to Docker Hub or a private container registry.
Add Input Validation: Validate incoming JSON payloads and configuration values.
Improve Error Handling: Add meaningful error messages so malformed inputs and execution failures are reported clearly.
Add Configuration Options: Extend the resource with additional source configuration parameters.
Improve Reusability: Make the resource configurable so it can be used across multiple Concourse pipelines.
📚 Conclusion

In this lab, we successfully built a custom Concourse resource type from scratch by implementing the standard check, in, and out scripts.

We packaged these scripts into a Docker image, tested them independently using a local test harness, and published the image to a local registry.

Finally, we integrated the custom resource into a Concourse pipeline, triggered a job that consumed the resource, and verified the job output and resource version history.

This project provides practical experience with custom Concourse resource development, Docker image packaging, local testing, and CI/CD pipeline integration.

Author: Your Name
Project: Custom Concourse Resource Lab
Platform: Concourse CI/CD

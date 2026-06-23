# Start from the clean, official Jenkins image
FROM jenkins/jenkins:lts

# Temporarily switch to the root user to install software
USER root

# Install the standard Docker command line tools cleanly
RUN apt-get update && apt-get install -y docker.io

# Switch back to the standard secure jenkins user context
USER jenkins
# Use official Python slim image
FROM python:3.11-slim

# Set working directory
WORKDIR /action

# Copy action script
COPY entrypoint.sh /action/entrypoint.sh

# Make script executable
RUN chmod +x /action/entrypoint.sh

# Set entrypoint
ENTRYPOINT ["/action/entrypoint.sh"]
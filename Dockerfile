FROM ubuntu:22.04

# Install Python for http.server
RUN apt-get update && apt-get install -y python3

# Copy the HTML file
COPY index.html /app/index.html

# Set working directory
WORKDIR /app

# Expose port 3000
EXPOSE 3000

# Command to run the server
CMD ["python3", "-m", "http.server", "3000"]
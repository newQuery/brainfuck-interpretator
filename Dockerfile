FROM ubuntu:22.04

# Install Python for http.server and bash for brain.sh
RUN apt-get update && apt-get install -y python3 bash

# Copy the HTML file and brain.sh script
COPY index.html /app/index.html
COPY brain.sh /app/brain.sh

# Make brain.sh executable
RUN chmod +x /app/brain.sh

# Set working directory
WORKDIR /app

# Expose port 3000
EXPOSE 3000

# Command to run the server (default)
# To run brain.sh interactively, use: docker run -it brainfuck-web /app/brain.sh
CMD ["python3", "-m", "http.server", "3000"]
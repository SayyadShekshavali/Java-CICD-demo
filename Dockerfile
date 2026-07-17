FROM eclipse-temurin:11-jdk

WORKDIR /app

COPY . .

# Install Ant
RUN apt-get update && apt-get install -y ant

# Build the project
RUN ant

# Run the application
CMD ["java", "-cp", "build", "Main"]
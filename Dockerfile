FROM python:3.12-slim

WORKDIR /app
COPY agent.json .

# Install lfx and only the dependencies your agent flow uses
RUN pip install --no-cache-dir lfx && \
    lfx requirements agent.json > requirements.txt && \
    if [ -s requirements.txt ]; then pip install --no-cache-dir -r requirements.txt; fi

EXPOSE 8080

# 0.0.0.0 + port 8080 matches Code Engine's default listening port
CMD ["lfx", "serve", "agent.json", "--host", "0.0.0.0", "--port", "8080"]

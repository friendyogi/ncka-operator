FROM alpine:3.20

# Install git, findutils, curl, and dependencies
RUN apk add --no-cache \
    git \
    findutils \
    curl \
    bash \
    ca-certificates

# Install latest stable kubectl
RUN curl -LO "https://dl.k8s.io/release/$(curl -sL https://dl.k8s.io/release/stable.txt)/bin/linux/amd64/kubectl" && \
    install -o root -g root -m 0755 kubectl /usr/local/bin/kubectl && \
    rm kubectl

# Default shell
CMD ["bash"]

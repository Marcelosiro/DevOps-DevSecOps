FROM jenkins/jenkins:lts-jdk17
USER root

# Install basic dependencies and Docker CLI
RUN apt-get update && apt-get install -y \
    lsb-release \
    curl \
    wget \
    python3 \
    python3-pip \
    unzip

RUN curl -fsSLo /usr/share/keyrings/docker-archive-keyring.asc \
    https://download.docker.com/linux/debian/gpg && \
    echo "deb [arch=$(dpkg --print-architecture) \
    signed-by=/usr/share/keyrings/docker-archive-keyring.asc] \
    https://download.docker.com/linux/debian \
    $(lsb_release -cs) stable" > /etc/apt/sources.list.d/docker.list && \
    apt-get update && apt-get install -y docker-ce-cli

# Install Semgrep (SAST - Static Application Security Testing)
RUN pip3 install semgrep --break-system-packages

# Install Gitleaks (secrets scanner)
RUN curl -sSL https://github.com/gitleaks/gitleaks/releases/download/v8.18.2/gitleaks_8.18.2_linux_arm64.tar.gz \
    | tar -xz -C /usr/local/bin gitleaks

# Install Conftest (Policy as Code)
RUN curl -sSL https://github.com/open-policy-agent/conftest/releases/download/v0.50.0/conftest_0.50.0_Linux_arm64.tar.gz \
    | tar -xz -C /usr/local/bin conftest

# Install Trivy (container scanner)
RUN curl -sfL https://raw.githubusercontent.com/aquasecurity/trivy/main/contrib/install.sh | sh -s -- -b /usr/local/bin

USER jenkins
RUN jenkins-plugin-cli --plugins "blueocean docker-workflow htmlpublisher"

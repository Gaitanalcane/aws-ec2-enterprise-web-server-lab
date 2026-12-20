
FROM docker:29.10.2-cli AS docker-cli

FROM jenkins/inbound-agent:jdk21

USER root

# Install Docker CLI
COPY --from=docker-cli /usr/local/bin/docker /usr/local/bin/docker

# Install Docker Buildx plugin
RUN mkdir -p /usr/local/libexec/docker/cli-plugins

COPY --from=docker-cli /usr/local/libexec/docker/cli-plugins/docker-buildx /usr/local/libexec/docker/cli-plugins/docker-buildx

USER jenkins

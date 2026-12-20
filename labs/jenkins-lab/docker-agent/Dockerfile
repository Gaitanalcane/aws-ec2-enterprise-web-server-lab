FROM docker:29.10.2-cli AS docker-cli

FROM jenkins/inbound-agent:jdk21

USER root

COPY --from=docker-cli /usr/local/bin/docker /usr/local/bin/docker

USER jenkins

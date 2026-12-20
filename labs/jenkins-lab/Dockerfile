FROM eclipse-temurin:21-jre

WORKDIR /app

COPY --chown=10001:10001 target/enterprise-cicd-app-1.0.0.jar /app/app.jar

USER 10001:10001

CMD ["java", "-cp", "/app/app.jar", "com.company.app.App"]

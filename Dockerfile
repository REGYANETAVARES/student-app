# ─────────────────────────────────────────────────────────
# Estágio 1: BUILD — compila o projeto com Maven
# ─────────────────────────────────────────────────────────
FROM maven:3.9-eclipse-temurin-17 AS builder

WORKDIR /app

# Copia o pom.xml primeiro para aproveitar cache do Maven
COPY pom.xml .
RUN mvn dependency:go-offline -q

# Copia o código-fonte e faz o build
COPY src ./src
RUN mvn clean package -DskipTests -q

# ─────────────────────────────────────────────────────────
# Estágio 2: RUNTIME — imagem final leve (sem Maven/JDK)
# ─────────────────────────────────────────────────────────
FROM eclipse-temurin:17-jre-alpine

WORKDIR /app

# Cria usuário não-root por segurança
RUN addgroup -S appgroup && adduser -S appuser -G appgroup
USER appuser

# Copia apenas o JAR gerado no estágio de build
COPY --from=builder /app/target/student-app-1.0.0.jar app.jar

# Porta da aplicação
EXPOSE 8080

# Health check nativo do Docker
HEALTHCHECK --interval=30s --timeout=10s --start-period=60s --retries=3 \
    CMD wget -qO- http://localhost:8080/actuator/health || exit 1

# Inicia a aplicação
ENTRYPOINT ["java", "-jar", "app.jar"]

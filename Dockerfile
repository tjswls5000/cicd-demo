# 자바 21 실행 환경만 들어 있는 가벼운 이미지에서 시작
FROM eclipse-temurin:21-jre

WORKDIR /app

# Gradle이 만든 실행 가능한 JAR를 이미지 안으로 복사
COPY build/libs/*.jar app.jar

EXPOSE 8080

ENTRYPOINT ["java", "-jar", "app.jar"]
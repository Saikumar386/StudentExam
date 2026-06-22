FROM eclipse-temurin:17-jdk

WORKDIR /app

COPY target/*.war app.war

EXPOSE 4049

ENTRYPOINT ["java","-Xms128m","-Xmx512m","-jar","app.war"]
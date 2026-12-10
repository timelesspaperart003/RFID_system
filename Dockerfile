FROM eclipse-temurin:17-jre-alpine
WORKDIR /app
COPY zhichuan-admin.jar app.jar
COPY update/ /app/profile/update/
# JVM参数，小服务器限制内存
ENTRYPOINT ["java","-Xms256m","-Xmx512m","-jar","app.jar","--ruoyi.profile=/app/profile"]
EXPOSE 10077

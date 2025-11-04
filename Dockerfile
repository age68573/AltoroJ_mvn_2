# 使用 Java 8 的 Tomcat 9
FROM tomcat:9.0-jre8

# 清空預設 webapps
RUN rm -rf /usr/local/tomcat/webapps/*

# 複製你 build 出來的 WAR，改名成 ROOT.war 方便以根路徑提供
COPY target/AltoroJ_mvn.war /usr/local/tomcat/webapps/ROOT.war

# 可選：調整 JVM 參數
ENV CATALINA_OPTS="-Xms256m -Xmx512m -XX:+UseG1GC -Dfile.encoding=UTF-8"

EXPOSE 8080


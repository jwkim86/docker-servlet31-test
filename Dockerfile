FROM tomcat:8.5.100-jre8-temurin-focal
RUN mkdir -p /usr/local/tomcat/webapps/ROOT/WEB-INF/classes/export
COPY target/*.war /usr/local/tomcat/webapps/ROOT.war
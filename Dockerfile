FROM tomcat:11.0-jdk21
COPY target/*.war /usr/local/tomcat/webapps/MyWebsite.war
EXPOSE 8080

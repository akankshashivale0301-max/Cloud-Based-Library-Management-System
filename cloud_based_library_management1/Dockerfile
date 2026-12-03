FROM tomcat:9.0-jdk17-temurin

RUN rm -rf /usr/local/tomcat/webapps/*

COPY . /usr/local/tomcat/webapps/ROOT/

EXPOSE 10000

RUN sed -i 's/8080/10000/g' /usr/local/tomcat/conf/server.xml

CMD ["catalina.sh", "run"]

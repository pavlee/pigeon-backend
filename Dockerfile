FROM openjdk:14-alpine
LABEL maintainer="Pavle Milic <pavlee43@gmail.com>"

SHELL ["/bin/sh", "-c"]

ENV SPRING_CONFIG_NAME application
ENV SPRING_CONFIG_LOCATION /opt/pigeon/

RUN addgroup pigeon \
    && adduser -D -G pigeon pigeon
RUN mkdir /usr/pigeon/ \
	&& mkdir /opt/pigeon/resources \ 
	&& mkdir /opt/pigeon/resources/images \
	&& mkdir /opt/pigeon/resources/thumbnails

COPY target/pigeon-*.jar /usr/pigeon/pigeon.jar
COPY /conf/test/application.properties /opt/pigeon/
WORKDIR /usr/pigeon/
RUN chmod 555 pigeon.jar

USER pigeon

CMD ["java", "-jar", "pigeon.jar"]
EXPOSE 8080
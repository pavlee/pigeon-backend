FROM openjdk:11-slim
LABEL maintainer="Pavle Milic <pavlee43@gmail.com>"

SHELL ["/bin/sh", "-c"]

ENV SPRING_CONFIG_NAME application
ENV SPRING_CONFIG_LOCATION /opt/pigeon/

RUN adduser pigeon \
    && adduser pigeon pigeon
RUN mkdir /opt/pigeon/ \
	&& mkdir /opt/pigeon/resources \ 
	&& mkdir /opt/pigeon/resources/images \
	&& mkdir /opt/pigeon/resources/images/profiles \
	&& mkdir /opt/pigeon/resources/images/deliveries \
	&& mkdir /opt/pigeon/resources/thumbnails\
	&& mkdir /opt/pigeon/resources/thumbnails\profiles\
	&& mkdir /opt/pigeon/resources/thumbnails\deliveries

COPY target/pigeon-0.0.1-SNAPSHOT.jar /opt/pigeon/pigeon.jar
COPY /conf/test/application.properties /opt/pigeon/
WORKDIR /opt/pigeon/
RUN chmod 555 pigeon.jar

USER pigeon

CMD ["java", "-jar", "pigeon.jar"]
EXPOSE 8081

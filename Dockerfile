FROM openjdk:14-alpine
LABEL maintainer="Pavle Milic <pavlee43@gmail.com>"

SHELL ["/bin/sh", "-c"]

RUN addgroup pigeon \
    && adduser -D -G pigeon pigeon
RUN mkdir /usr/pigeon/

COPY target/pigeon-*.jar /usr/pigeon/pigeon.jar
WORKDIR /usr/pigeon/
RUN chmod 555 pigeon.jar

USER pigeon

CMD ["java", "-jar", "pigeon.jar"]
EXPOSE 8080
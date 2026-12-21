FROM europe-north1-docker.pkg.dev/cgr-nav/pull-through/nav.no/jre:openjdk-25
#trigg henting av nytt baseimage
WORKDIR /app
ENV TZ="Europe/Oslo"
EXPOSE 8080
COPY build/libs/hm-grunndata-import-all.jar ./app.jar
CMD ["-jar", "app.jar"]
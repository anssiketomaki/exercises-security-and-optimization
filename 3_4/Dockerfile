FROM docker:latest

RUN apk add --no-cache git

WORKDIR /usr/src/script

COPY ./builder.sh .

RUN chmod +x builder.sh

ENTRYPOINT [ "/usr/src/script/builder.sh" ]

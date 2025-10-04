FROM python:latest AS builder

LABEL maintainer="Group 2"

RUN mkdir -p /app
COPY ./server.py /app/
COPY ./crawler.cfg /app/
COPY ./html /app/
WORKDIR /app

EXPOSE 8015 8080

CMD ["python3", "-u", "server.py"]
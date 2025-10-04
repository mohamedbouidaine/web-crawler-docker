FROM python:latest AS builder

LABEL maintainer="Group 2"

RUN mkdir -p /app
COPY ./client.py /app/
COPY ./crawler.cfg /app/
WORKDIR /app

RUN pip3 install -q requests --upgrade
RUN pip3 install -q bs4 --upgrade

EXPOSE 8015 8080

CMD ["python3", "client.py"]
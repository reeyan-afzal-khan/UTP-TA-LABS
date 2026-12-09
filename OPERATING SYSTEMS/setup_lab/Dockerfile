FROM ubuntu:24.04

ARG LAB_UID=1001
ARG LAB_GID=1001
COPY packages.txt /tmp/utp-os-packages.txt
RUN apt-get update \
    && xargs apt-get install -y --no-install-recommends < /tmp/utp-os-packages.txt \
    && rm -rf /var/lib/apt/lists/* /tmp/utp-os-packages.txt \
    && groupadd --non-unique --gid "$LAB_GID" student \
    && useradd --non-unique --uid "$LAB_UID" --gid student --create-home --shell /bin/bash student

USER student
ENV HOME=/home/student USER=student
WORKDIR /course

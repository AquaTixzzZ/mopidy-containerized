FROM ubuntu:22.04

RUN apt-get update && apt-get install -y wget  && \
     mkdir -p /etc/apt/keyrings && \
     wget -q -O /etc/apt/keyrings/mopidy-archive-keyring.gpg https://apt.mopidy.com/mopidy.gpg && \
     wget -q -O /etc/apt/sources.list.d/mopidy.list https://apt.mopidy.com/bullseye.list && \
      apt update && apt install mopidy -y

CMD ["/bin/bash"]

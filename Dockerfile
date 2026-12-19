FROM ubuntu:26.04

# Let's encrypt
RUN export TERM=dumb ; export DEBIAN_FRONTEND=noninteractive ; apt-get update && apt-get install -y \
  openssh-server=1:10.2p1-2ubuntu3.8 \
  openssh-client=1:10.2p1-2ubuntu3.8 \
  rsync \
  && apt-get clean && rm -rf /var/lib/apt/lists/*

  # Init script
COPY assets/init.sh /
RUN chmod u+x /init.sh

EXPOSE 22

CMD /init.sh

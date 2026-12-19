FROM ubuntu:26.10

# Let's encrypt
RUN export TERM=dumb ; export DEBIAN_FRONTEND=noninteractive ; apt-get update && apt-get install -y \
  openssh-server=1:10.5p1-1ubuntu3.1 \
  openssh-client=1:10.5p1-1ubuntu3.1 \
  rsync \
  && apt-get clean && rm -rf /var/lib/apt/lists/*

  # Init script
COPY assets/init.sh /
RUN chmod u+x /init.sh

EXPOSE 22

CMD /init.sh

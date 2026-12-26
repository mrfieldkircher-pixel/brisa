FROM debian:bookworm-slim
RUN apt-get update && apt-get install -y --no-install-recommends xvfb x11-utils x11vnc fluxbox novnc websockify nginx-light apache2-utils xterm mousepad pcmanfm dbus-x11 fonts-dejavu-core tini ca-certificates nano curl procps && rm -rf /var/lib/apt/lists/* && useradd -m -s /bin/bash brisa
COPY --chmod=755 start.sh nginx.conf menu index.html ajuda.txt /opt/brisa/
USER brisa
WORKDIR /home/brisa
EXPOSE 10000
ENTRYPOINT ["/usr/bin/tini","-g","--","bash","/opt/brisa/start.sh"]

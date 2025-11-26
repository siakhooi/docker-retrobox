FROM ubuntu:24.04

ENV DEBIAN_FRONTEND=noninteractive

RUN apt-get update && \
    apt-get install -y \
    dosbox \
    git \
    x11vnc \
    xvfb \
    && apt clean

    # novnc \
    # websockify \

    # net-tools
    # xterm \

    # apt-get clean && rm -rf /var/lib/apt/lists/*

# RUN useradd -m docker


# USER docker
WORKDIR /home/docker

RUN git clone https://github.com/novnc/noVNC.git && \
    git clone https://github.com/novnc/websockify noVNC/utils/websockify && \
    ln -s /home/docker/noVNC/vnc.html /home/docker/noVNC/index.html

COPY --chmod=755 ./start.sh /home/docker/

CMD ["./start.sh"]

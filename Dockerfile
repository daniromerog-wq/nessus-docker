FROM debian:bookworm-slim

ENV DEBIAN_FRONTEND=noninteractive

ENV NESSUS_VERSION=10.12.0
ENV NESSUS_DEB=Nessus-${NESSUS_VERSION}-debian10_amd64.deb

RUN apt-get update && \
    apt-get install -y --no-install-recommends \
        curl \
        ca-certificates && \
    curl -o /tmp/${NESSUS_DEB} \
        "https://www.tenable.com/downloads/api/v2/pages/nessus/files/${NESSUS_DEB}" && \
    dpkg -i /tmp/${NESSUS_DEB} || apt-get install -f -y && \
    rm -f /tmp/${NESSUS_DEB} && \
    apt-get clean && \
    rm -rf /var/lib/apt/lists/* /tmp/* /var/tmp/*

VOLUME ["/opt/nessus/var/nessus", "/opt/nessus/var/nessus/logs"]

EXPOSE 8834

CMD ["/opt/nessus/sbin/nessusd"]

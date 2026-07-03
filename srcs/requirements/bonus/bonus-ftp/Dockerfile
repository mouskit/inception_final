FROM debian:bookworm

RUN apt update && apt install -y vsftpd && rm -rf /var/lib/apt/lists/*

COPY /conf/vsftpd.conf /etc/vsftpd.conf
COPY /tools/entrypoint.sh /entrypoint.sh

RUN mkdir -p /var/run/vsftpd/empty && \
    chmod 755 /var/run/vsftpd/empty

RUN chmod +x /entrypoint.sh

EXPOSE 21 21000-21010

CMD ["/entrypoint.sh"]



FROM mcr.microsoft.com/mssql/server:2022-latest

COPY --chown=10001:0 src/ /pbd/src/
COPY --chown=10001:0 docker/ /pbd/docker/

ENTRYPOINT ["/bin/bash", "/pbd/docker/entrypoint.sh"]

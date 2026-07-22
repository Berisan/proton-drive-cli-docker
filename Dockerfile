# syntax=docker/dockerfile:1
# check=skip=SecretsUsedInArgOrEnv

FROM alpine:latest

# Dependencies
RUN apk add --no-cache libstdc++

ADD --chmod=+x https://proton.me/download/drive/cli/0.6.0/linux-x64-musl/proton-drive /proton-drive

ENV PROTON_DRIVE_CACHE_DIR=/proton-drive-data
ENV PROTON_DRIVE_CREDENTIALS_STORE=unsafe_file

ENTRYPOINT ["/proton-drive"]
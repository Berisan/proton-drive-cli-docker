# proton-drive-cli-docker

> [!CAUTION]
> This is an unofficial project and **NOT ENDORSED** by Proton AG.
>
> Running untrusted third-party software risks system compromise, data theft, and malware infection.
>
> Additionally, in this Docker image, the CLI will **STORE CREDENTIALS IN A PLAINTEXT FILE**. This is for testing purposes only!
> Set `PROTON_DRIVE_CREDENTIALS_STORE` to change this behavior.

Packaging the [Proton Drive CLI](https://github.com/ProtonDriveApps/sdk/tree/main/cli) into an Alpine Linux Docker container.

## Usage

Build the image:

```sh
docker build -t cli-test:latest .
```

Example run command:

```sh
docker run -it --rm -v ~/proton-drive-data:/proton-drive-data -v ~/proton-drive-workdir:/workdir cli-test:latest
```

Volumes required:

- `/proton-drive-data`: Cache and application files used by the CLI are stored here.
- `/workdir`: Used for accessing files/folders from the host system for up/downloading.

Learn about CLI usage in the [README](https://github.com/ProtonDriveApps/sdk/blob/main/cli/README.md#usage).

### Notes

This project sets `PROTON_DRIVE_CACHE_DIR` and `PROTON_DRIVE_CREDENTIALS_STORE`. Learn about environment variables in the [README](https://github.com/ProtonDriveApps/sdk/blob/main/cli/README.md#environment-variables).

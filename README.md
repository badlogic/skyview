# skyview

A Bluesky thread reader.

## Running with Docker

You can run Skyview using Docker Compose.

1.  Create a `.env` file from the example:

    ```bash
    cp .env.example .env
    ```

2.  Edit the `.env` file and add your Bluesky credentials. For `MEDIAMASK_APP_PASSWORD`, you can generate an app password at [https://bsky.app/settings/app-passwords](https://bsky.app/settings/app-passwords).

3.  Build and run the Docker container:

    ```bash
    docker-compose up --build
    ```

    Skyview will be available at [http://localhost:8080](http://localhost:8080).

## Public Instances

| URL | Country |
| --- | --- |
| [sv.aqbifzl.pl](https://sv.aqbifzl.pl) | PL |

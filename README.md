# Guest App

Self-hosted guest access for Home Assistant.

## Self-host

You need Docker with Compose, a Home Assistant access token, and SMTP credentials.

1. Clone the repo and copy the environment template:

   ```sh
   git clone https://github.com/edvardsmazprecnieks/Guest_App.git
   cd Guest_App
   cp .env.example .env
   ```

2. Fill in `.env`. Set `APP_VERSION` to a published image tag, enter your Home Assistant and SMTP settings, and run `openssl rand -hex 32` twice to generate separate values for `POSTGRES_PASSWORD` and `OTP_SECRET`. Set `APP_ORIGIN=http://localhost:3000`.

3. Start the app:

   ```sh
   docker compose -f compose.yaml -f compose.local.yaml up -d
   ```

Open `http://localhost:3000` on the Docker host. PostgreSQL is initialized automatically; `db-push` exiting with code `0` is expected.
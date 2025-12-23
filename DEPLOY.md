# Prerequisites

## General

Make sure you have all of your changes onto the `main` branch. The deploy will only be made from that branch.

## For Staging Deployment

Before deploying to staging, you need to configure the domain in Google Cloud Console:

1. Go to the [Google Cloud Console](https://console.cloud.google.com/)
2. Navigate to your project
3. Add the staging domain name: `[project-name].eventya-staging.net`
4. Configure the necessary DNS settings to point to your staging server

# Deploy to Production using evt_deployment

1. SSH into the server:

   ```bash
   ssh root@46.101.132.161 or ssh deployer
   ```

2. Run the deploy command:

   ```bash
   deploy
   ```

3. Follow the instructions on selecting the project you wish to deploy using Kamal.

# Deploy to Staging

To deploy to the staging environment:

1. Make sure you have configured your `config/deploy.staging.yml` file with:

   - Your staging server IP address
   - Your staging subdomain (e.g., `myproject.eventya-staging.net`)
   - Docker Hub repository name
   - All necessary environment variables

2. Deploy to staging using Kamal:

   ```bash
   kamal staging -d deploy
   ```

   This command will:

   - Build and push your Docker image
   - Deploy the application to your staging server
   - Set up accessories (PostgreSQL, Meilisearch)
   - Configure SSL via Let's Encrypt

3. To view staging logs:

   ```bash
   kamal staging logs -f
   ```

4. To access the staging console:
   ```bash
   kamal staging console
   ```

## Staging-Specific Commands

- **Deploy**: `kamal staging -d deploy`
- **Restart**: `kamal staging -d app restart`
- **View logs**: `kamal staging logs -f`
- **Console access**: `kamal staging console`
- **Shell access**: `kamal staging shell`
- **Database console**: `kamal staging dbc`

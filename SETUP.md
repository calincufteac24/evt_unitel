# Setup Project (Eventya Boilerplate)

This guide explains how to set up a new project using the boilerplate.

## 1. Create the Project

Use the GitHub CLI to create a new repository from this template:

```bash
gh repo create evt_[PROJECT_NAME] --template eventya/evt_boilerplate --public --clone
cd evt_[PROJECT_NAME]
```

Run the initialization generator. It will ask you for IPs, domains, names, and the **Rails Master Key**.

It will automatically:
- Update all config files
- Create `config/master.key`
- Run `bundle install` (already handled by you) & `yarn install`
- Run `rails db:prepare`
- Run `yarn build`

```bash
# First, install gems so the generator can boot
bundle install

# Then run the generator
bin/rails generate stejar:website
```

## 3. Manual Steps (Keys & Credentials)

If you didn't provide specific keys during Step 2, you must handle them manually:

### Master Key
Copy `config/master.key` from an existing project if you skipped it during `init_project.rb`.

### Google Storage Credentials
Copy the service account file for GCS:
```bash
cp ../evt_boilerplate/config/google_storage_service_account.json config/google_storage_service_account.json
```

### Bugsnag Setup
1. Mergi la [Bugsnag Stability Center](https://app.bugsnag.com/organizations/eventya-co-srl/stability-center) si adauga un Proiect de Rails nou.
2. Ia copy / paste API KEY-ul si introdu-l in credentiale:
   `EDITOR='code --wait' rails credentials:edit`
   Add:
   ```yaml
   bugsnag:
      api_key: [BUGSNAG_API_KEY]
   ```

## 4. External Services & Assets

1. **DockerHub**: Creaza repo in [DockerHub eventyapublisher](https://hub.docker.com/repositories/eventyapublisher) -> Create repository.
2. **ReCaptcha**: Daca e inclus Brad si e activata optiunea `require_recaptcha_on_ticket_creation = true` atunci trebuie adaugat domeniul website-ului ca whitelist in [Google Cloud Console](https://console.cloud.google.com/security/recaptcha/6Lc6_S8rAAAAAG6WAg8EvaVFUjljlAFNozfrhJFN/edit?authuser=0&inv=1&invt=AbwqiA&project=eventya-ro-1734592996292).
3. **Chatbot**: Daca ai nevoie de chatbot intra in `app/javascript/chatbot.js` si modifica `WEBHOOK_ID`. Altfel sterge din layout-ul aplicatiei referintele catre JS si CSS.
4. **Branding**:
   - Schimba `app/assets/images/favicon.png` si `app/assets/images/brand_logo.png`.
   - Adauga custom Theme in `app/assets/stylesheets/theme.css`.
5. **Deployment Project**: Anunta-i pe Andrei sau Ionut sa updateze proiectul `evt_deployment` cu acest nou proiect.

## 5. Development Launch

Since `bin/init_project.rb` already prepared the database and built the assets, you can just start the server:

```bash
foreman start
```

## 6. Deploy (Kamal)

### Configuration
Schimba porturile din `config/deploy.yml` daca mai ruleaza alte aplicatii pe acea masina.

Ex:
- **PostgreSQL**: 5435
  `POSTGRES_PORT: 5435`
  `port: "127.0.0.1:5435:5432"` (expune portul extern 5435 mapat la cel intern 5432).
- **Meilisearch**: 7702
  `port: "127.0.0.1:7702:7700"`
  `--http-addr: [NUME_PROIECT]-meilisearch:7702`
  Schimba si in `config/initializers/stejar.rb`: `url: "http://[NUME_PROIECT]-meilisearch:7702"`.

### Commands
```bash
# First setup
kamal setup

# Subsequent deploys
kamal deploy
```
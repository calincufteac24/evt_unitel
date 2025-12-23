# EVT Boilerplate

Boilerplate system built with Rails and Stejar CMS.

## 🚀 Quick Start

```bash
# Setup development environment
bin/dev-setup

# Start development server
foreman start
```


## ➕ Creating a New Project

To create a new project using this boilerplate, you can use the GitHub CLI and then run the initialization script:

```bash
# 1. Create a new repo from this template (replace 'evt_my_project' with your project name)
gh repo create evt_my_project --template eventya/evt_boilerplate --public

# 2. Clone and enter the project
cd evt_my_project

# 3. Install gems
bundle install

# 4. Run the initialization generator
bin/rails generate stejar:website
```

The generator will ask you for:
- Project name (Human and Slug)
- Production and Staging IP addresses
- Domain names
- Database ports
- Google Analytics ID

It will automatically update all configuration files (`deploy.yml`, `database.yml`, `stejar.rb`, etc.) with your project details.

## 📚 Resources

- [Deployment Guide](./DEPLOY.md)
- [Setup Guide](./SETUP.md)
- [Data Management](./DATA.md)
- [Setup Firewall](./SETUP_FIREWALL.md)
# Deployment Guide - Restaurant Discovery Platform

## Overview

This guide covers the deployment setup for the Restaurant Discovery Platform using Kamal 2 for containerized deployment to `hci.andreasarnol.com`.

## Prerequisites

### Server Requirements
- **Server**: Ubuntu 20.04+ or similar Linux distribution
- **IP Address**: 194.163.157.83
- **Domain**: hci.andreasarnol.com (should point to the server IP)
- **Docker**: Installed and running
- **SSH Access**: Key-based authentication configured

### Local Requirements
- Ruby 3.2.0+
- Docker (for building images)
- Kamal 2 gem installed
- GitHub CLI (optional, for container registry)

## Initial Server Setup

### 1. Server Preparation

```bash
# Update system
sudo apt update && sudo apt upgrade -y

# Install Docker
curl -fsSL https://get.docker.com -o get-docker.sh
sudo sh get-docker.sh
sudo usermod -aG docker $USER

# Install Docker Compose
sudo curl -L "https://github.com/docker/compose/releases/latest/download/docker-compose-$(uname -s)-$(uname -m)" -o /usr/local/bin/docker-compose
sudo chmod +x /usr/local/bin/docker-compose

# Reboot to apply Docker group changes
sudo reboot
```

### 2. SSH Key Setup

```bash
# On your local machine, copy your SSH key to the server
ssh-copy-id root@194.163.157.83

# Test SSH connection
ssh root@194.163.157.83
```

## GitHub Container Registry Setup

### 1. Create Personal Access Token
1. Go to GitHub → Settings → Developer settings → Personal access tokens
2. Generate new token with `write:packages` and `read:packages` permissions
3. Save the token securely

### 2. Configure Registry Authentication
```bash
# Login to GitHub Container Registry
echo $GITHUB_TOKEN | docker login ghcr.io -u andreasarnol02 --password-stdin
```

## Kamal Configuration

### 1. Environment Variables Setup

Create `.kamal/secrets` file with the following variables:

```bash
# Registry authentication
KAMAL_REGISTRY_PASSWORD=your_github_token_here

# Rails application secrets
RAILS_MASTER_KEY=your_rails_master_key_here

# Email service (Brevo)
BREVO_API_KEY=your_brevo_api_key_here

# Cloud storage (Cloudflare R2)
CLOUDFLARE_R2_ACCESS_KEY_ID=your_r2_access_key_here
CLOUDFLARE_R2_SECRET_ACCESS_KEY=your_r2_secret_key_here
CLOUDFLARE_R2_BUCKET=your_r2_bucket_name_here
CLOUDFLARE_R2_ENDPOINT=https://your_account_id.r2.cloudflarestorage.com
```

### 2. Deploy Configuration

The deployment is configured in `config/deploy.yml`:

- **Service Name**: restaurant-hub
- **Image Registry**: GitHub Container Registry (ghcr.io)
- **Domain**: hci.andreasarnol.com
- **SSL**: Automatic Let's Encrypt certificates
- **Database**: SQLite (with persistent volume)
- **Cache**: Redis 7.0

## Deployment Process

### 1. Initial Deployment

```bash
# Install Kamal
gem install kamal

# Setup Kamal (if not already done)
kamal setup

# Deploy the application
kamal deploy
```

### 2. Database Setup

```bash
# Create and migrate databases (SQLite databases are created automatically)
kamal app exec "bin/rails db:migrate"

# Seed the database (optional)
kamal app exec "bin/rails db:seed"

# Create admin user (in Rails console)
kamal app exec --interactive "bin/rails console"
# In console:
# AdminUser.create!(
#   name: "Super Admin",
#   email: "admin@hci.andreasarnol.com",
#   password: "secure_password",
#   password_confirmation: "secure_password",
#   role: "super_admin",
#   confirmed_at: Time.current
# )
```

## CI/CD Pipeline

### GitHub Actions Setup

The CI/CD pipeline is configured with GitHub Actions:

#### 1. Required Secrets

Add these secrets to your GitHub repository (Settings → Secrets and variables → Actions):

```
SSH_PRIVATE_KEY=your_private_ssh_key
RAILS_MASTER_KEY=your_rails_master_key
BREVO_API_KEY=your_brevo_api_key
CLOUDFLARE_R2_ACCESS_KEY_ID=your_r2_access_key
CLOUDFLARE_R2_SECRET_ACCESS_KEY=your_r2_secret_key
CLOUDFLARE_R2_BUCKET=your_r2_bucket_name
CLOUDFLARE_R2_ENDPOINT=your_r2_endpoint
```

#### 2. Workflow Triggers

- **CI Pipeline**: Runs on push/PR to `main` and `develop` branches
- **Deployment**: Runs on push to `main` branch only

#### 3. Pipeline Stages

1. **Test**: Run RSpec tests, system tests
2. **Lint**: RuboCop and Brakeman security checks
3. **Assets**: Precompile and verify assets
4. **Deploy**: Deploy to production using Kamal

## SSL Configuration

### Automatic SSL with Let's Encrypt

Kamal automatically configures SSL certificates using Let's Encrypt:

1. Ensure domain points to server IP
2. Kamal proxy handles certificate generation
3. Automatic renewal is configured

### Cloudflare Integration

Cloudflare is used for:
- **DNS Management**: Domain name resolution
- **Reverse Proxy**: Traffic routing and SSL termination
- **CDN**: Global content delivery
- **DDoS Protection**: Security and performance
- **R2 Storage**: File storage and management

Configuration:
1. Set SSL/TLS encryption mode to "Full"
2. Enable "Always Use HTTPS"
3. Configure appropriate security settings

## Monitoring and Maintenance

### 1. Application Monitoring

```bash
# View application logs
kamal app logs -f

# Check application status
kamal app details

# View container status
kamal traefik details
```

### 2. Database Maintenance

```bash
# Access database console
kamal app exec --interactive "bin/rails dbconsole"

# Create database backup (SQLite)
kamal app exec "sqlite3 storage/production.sqlite3 .dump > /tmp/backup.sql"

# Copy backup from container
kamal app exec "cat /tmp/backup.sql" > ./backup.sql

# Restore database from backup
kamal app exec "sqlite3 storage/production.sqlite3 < /tmp/backup.sql"
```

### 3. Updates and Rollbacks

```bash
# Deploy new version
kamal deploy

# Rollback to previous version
kamal app rollback

# View deployment history
kamal app images
```

## Troubleshooting

### Common Issues

#### 1. SSL Certificate Issues
```bash
# Check certificate status
kamal traefik logs

# Force certificate renewal
kamal traefik reboot
```

#### 2. Database Issues
```bash
# Check SQLite database file permissions
kamal app exec "ls -la storage/"

# Check database integrity
kamal app exec "sqlite3 storage/production.sqlite3 'PRAGMA integrity_check;'"
```

#### 3. Application Not Starting
```bash
# Check application logs
kamal app logs

# Check environment variables
kamal app exec "env | grep RAILS"
```

### Health Checks

The application includes health check endpoints:

- **Application Health**: `https://hci.andreasarnol.com/up`
- **Database Health**: Included in main health check

## Security Considerations

### 1. Server Security
- Keep server updated with security patches
- Configure firewall (UFW) to only allow necessary ports
- Use SSH key authentication only
- Regular security audits

### 2. Application Security
- Keep Rails and gems updated
- Regular Brakeman security scans
- Secure environment variable management
- Database connection encryption

### 3. SSL/TLS Security
- Use strong SSL/TLS configurations
- Enable HSTS headers
- Regular certificate monitoring

## Performance Optimization

### 1. Application Performance
- Enable Rails caching in production
- Optimize database queries
- Use CDN for static assets
- Monitor application performance

### 2. Database Performance
- Regular database maintenance
- Query optimization
- Connection pooling
- Database monitoring

### 3. Infrastructure Performance
- Monitor server resources
- Scale horizontally if needed
- Optimize Docker images
- Use appropriate server sizing

## Backup Strategy

### 1. Database Backups
```bash
# Daily automated backup script
#!/bin/bash
DATE=$(date +%Y%m%d_%H%M%S)
kamal accessory exec db "pg_dump -U postgres restaurant_production" > "backup_$DATE.sql"
# Upload to cloud storage
```

### 2. Application Backups
- Code is backed up in Git repository
- Container images are stored in registry
- Configuration files in version control

### 3. File Storage Backups
- Cloudflare R2 provides built-in redundancy
- Regular backup verification
- Cross-region replication if needed

## Scaling Considerations

### Horizontal Scaling
```yaml
# In deploy.yml, add more servers:
servers:
  web:
    - 194.163.157.83
    - 194.163.157.84  # Additional server
  job:
    hosts:
      - 194.163.157.85  # Dedicated job server
```

### Load Balancing
- Use Kamal's built-in load balancing
- Configure health checks
- Session affinity if needed

### Database Scaling
- Read replicas for read-heavy workloads
- Connection pooling optimization
- Database sharding if necessary

This deployment guide provides a comprehensive setup for production deployment of the Restaurant Discovery Platform using modern DevOps practices with Kamal 2.

# Deploying Rayshader App to the Cloud

## Option 1: shinyapps.io (Recommended - Free & Easy)

### Step 1: Create Account
1. Go to https://www.shinyapps.io/
2. Sign up for a free account
3. Note your account name (you'll need this)

### Step 2: Install rsconnect Package
```r
install.packages("rsconnect")
```

### Step 3: Configure Your Account
1. Log into shinyapps.io
2. Go to Account > Tokens
3. Click "Show" then "Show Secret"
4. Copy the command that looks like:
```r
rsconnect::setAccountInfo(
  name='your-account-name',
  token='YOUR-TOKEN',
  secret='YOUR-SECRET'
)
```
5. Run that command in R

### Step 4: Deploy the App
```r
# Set working directory to the app folder
setwd("path/to/rayshader/rayshader_app")

# Deploy!
rsconnect::deployApp(
  appName = "rayshader-explorer",
  appTitle = "Rayshader 3D Map Explorer"
)
```

### Step 5: Share!
After deployment, you'll get a URL like:
`https://your-account-name.shinyapps.io/rayshader-explorer/`

Share this URL with anyone - they can use the app directly in their browser!

### Managing Your App
- View at: https://www.shinyapps.io/admin/#/applications
- Check usage, logs, and settings
- Free tier: 25 active hours/month (resets monthly)
- App sleeps after 15 min of inactivity (wakes up when accessed)

---

## Option 2: Hugging Face Spaces (Free Alternative)

Hugging Face offers free hosting for interactive ML/data apps.

### Setup:
1. Create account at https://huggingface.co/
2. Create a new Space (Docker type)
3. Create a Dockerfile:

```dockerfile
FROM rocker/shiny:latest

# Install system dependencies
RUN apt-get update && apt-get install -y \
    libpng-dev \
    libjpeg-dev \
    libglu1-mesa-dev \
    && rm -rf /var/lib/apt/lists/*

# Install R packages
RUN R -e "install.packages(c('shiny', 'rayshader', 'rgl'), repos='https://cran.rstudio.com/')"

# Copy app files
COPY rayshader_app/app.R /srv/shiny-server/app.R

# Expose port
EXPOSE 7860

# Run app
CMD ["R", "-e", "shiny::runApp('/srv/shiny-server', host='0.0.0.0', port=7860)"]
```

4. Push your code to the Space repository
5. App will be available at: `https://huggingface.co/spaces/your-username/rayshader-app`

---

## Option 3: Posit Cloud (formerly RStudio Cloud)

Run RStudio entirely in the browser!

1. Go to https://posit.cloud/
2. Create free account (25 project hours/month)
3. Create new project
4. Upload your app files
5. Install packages: `install.packages(c("shiny", "rayshader", "rgl"))`
6. Run the app
7. Click "Publish" to share with others

**Benefit**: Others can see AND edit the code, great for collaboration!

---

## Option 4: Self-Hosted on Cloud Server

For more control, deploy on AWS, Google Cloud, or DigitalOcean:

### Quick Setup (DigitalOcean Droplet):
1. Create Ubuntu droplet ($5/month)
2. Install R and Shiny Server:
```bash
# Install R
sudo apt-get update
sudo apt-get install -y r-base

# Install Shiny Server
wget https://download3.rstudio.org/ubuntu-18.04/x86_64/shiny-server-1.5.20.1002-amd64.deb
sudo gdebi shiny-server-1.5.20.1002-amd64.deb

# Install packages
sudo su - -c "R -e \"install.packages(c('shiny','rayshader','rgl'))\""

# Copy your app
sudo cp -r rayshader_app /srv/shiny-server/
```
3. Access at: `http://your-server-ip:3838/rayshader_app/`

---

## Comparison

| Option | Cost | Ease | Performance | Best For |
|--------|------|------|-------------|----------|
| **shinyapps.io** | Free tier | ⭐⭐⭐⭐⭐ Easiest | Good | Quick demos, sharing |
| **Hugging Face** | Free | ⭐⭐⭐ Moderate | Good | ML/data community |
| **Posit Cloud** | Free tier | ⭐⭐⭐⭐ Easy | Good | Collaboration, teaching |
| **Self-hosted** | $5+/month | ⭐⭐ Complex | Excellent | Production, full control |

---

## Recommendation

**Start with shinyapps.io** - it's free, takes 5 minutes, and just works!

The free tier gives you 25 hours of active use per month, which is plenty for demos and sharing with colleagues.

---

## Troubleshooting

### App deployment fails
- Check package dependencies are listed correctly
- Verify all files are in the app directory
- Check shinyapps.io logs for errors

### App is slow
- rayshader is computationally intensive
- Consider reducing matrix size for cloud deployment
- Upgrade to paid tier for better performance

### Hit usage limits
- Apps sleep after 15 min inactivity (free tier)
- Upgrade to paid plan for more hours
- Use self-hosted option for unlimited usage

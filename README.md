# 🎅 Secret Santa App

A Rails application to organize Secret Santa gift exchanges with WhatsApp notifications.

## Features

- 🎄 Create and manage multiple Secret Santa exchanges
- 👥 Add participants with optional WhatsApp numbers and gift preferences
- 🎲 Automatic random pairing generation (ensures no one gifts themselves)
- 💬 Optional: Send notifications via WhatsApp Web (copy/paste) or WhatsApp Business API
- 💰 Set budget ranges for each exchange
- 📊 Admin dashboard to track all pairings and message status
- 🌍 Multi-language message support (English, French, German)

## Requirements

- Ruby 3.4.3+
- SQLite3
- Rails 8.1.1
- Node.js (for asset compilation)

## Installation

1. **Clone the repository**
   ```bash
   git clone <repository-url>
   cd secret-santa
   ```

2. **Install Ruby dependencies**
   ```bash
   bundle install
   ```

3. **Setup the database**
   ```bash
   rails db:create
   rails db:migrate
   ```

4. **Configure WhatsApp (Optional - see below)**
   ```bash
   cp .env.example .env
   # Edit .env with your configuration
   ```

5. **Start the development server**
   ```bash
   bin/dev
   ```

6. **Visit the application**
   Open your browser to `http://localhost:3000`

## WhatsApp Configuration

The application supports two methods for sending WhatsApp messages:

### Method 1: WhatsApp Web (Default - No API Required) ✅ RECOMMENDED

This is the **default and easiest method**. It uses WhatsApp Web links (wa.me URLs) and requires no API credentials.

**How it works:**
- When you click "Send WhatsApp", it opens WhatsApp Web/App with a pre-filled message
- You just need to click "Send" in WhatsApp
- Works on both mobile and desktop
- No setup required!

**Configuration:**
```yaml
# config/whatsapp.yml
method: web  # This is the default
```

Or via environment variable:
```bash
# .env
WHATSAPP_METHOD=web
```

### Method 2: WhatsApp Business API (Advanced) 🚀

For automated sending without user interaction, you can use the WhatsApp Business API. This requires:

1. A Facebook Business account
2. A WhatsApp Business API account
3. API credentials from Meta

**How to get credentials:**

1. **Create a Meta for Developers account**
   - Go to: https://developers.facebook.com/
   - Sign up or log in with your Facebook account

2. **Create an App**
   - Click "My Apps" → "Create App"
   - Choose "Business" as the app type
   - Fill in your app details

3. **Add WhatsApp to your app**
   - In your app dashboard, click "Add Product"
   - Select "WhatsApp" and click "Set Up"

4. **Get your credentials**
   - **Phone Number ID**: Found in WhatsApp → API Setup → Phone number
   - **Access Token**: In WhatsApp → API Setup → Temporary access token (or create a permanent one)
   - **API URL**: Usually `https://graph.facebook.com/v18.0`

5. **Configure the app**

   **Option A: Using environment variables (Recommended for production)**
   ```bash
   # .env
   WHATSAPP_METHOD=business_api
   WHATSAPP_API_KEY=your_access_token_here
   WHATSAPP_API_URL=https://graph.facebook.com/v18.0
   WHATSAPP_PHONE_NUMBER_ID=your_phone_number_id
   WHATSAPP_DEFAULT_SENDER_NAME=Secret Santa Organizer
   ```

   **Option B: Using YAML config**
   ```yaml
   # config/whatsapp.yml
   production:
     method: business_api
     api_key: <%= ENV['WHATSAPP_API_KEY'] %>
     api_url: <%= ENV['WHATSAPP_API_URL'] %>
     phone_number_id: <%= ENV['WHATSAPP_PHONE_NUMBER_ID'] %>
     default_sender_name: Secret Santa Organizer
   ```

**Testing the Business API:**

Meta provides a test number for development:
- In your app dashboard, go to WhatsApp → API Setup
- You can send test messages to verified phone numbers
- Add test phone numbers in the "To" field section

**Important notes for Business API:**
- You need to verify your business with Meta
- There are message limits (conversation limits per 24h)
- Free tier allows limited messages
- Production requires a WhatsApp Business Account approval
- Recipients must have opted in to receive messages

## Configuration with anyway_config

The app uses [anyway_config](https://github.com/palkan/anyway_config) for flexible configuration management.

**Priority order (highest to lowest):**
1. Environment variables (e.g., `WHATSAPP_METHOD`)
2. YAML config file (`config/whatsapp.yml`)
3. Default values

**Available configuration options:**

| Option | Environment Variable | Default | Description |
|--------|---------------------|---------|-------------|
| method | `WHATSAPP_METHOD` | `web` | `web` or `business_api` |
| api_key | `WHATSAPP_API_KEY` | - | WhatsApp Business API access token |
| api_url | `WHATSAPP_API_URL` | - | WhatsApp API base URL |
| phone_number_id | `WHATSAPP_PHONE_NUMBER_ID` | - | Your WhatsApp Business phone number ID |
| default_sender_name | `WHATSAPP_DEFAULT_SENDER_NAME` | `Secret Santa Organizer` | Name shown in messages |

## Usage Guide

### 1. Create an Exchange
- Go to the home page
- Click "New Exchange"
- Fill in: Name, Budget Min/Max, Year (optional)
- Click "Create Exchange"

### 2. Add Participants
- Click "Manage Participants" on your exchange
- Click "Add Participant"
- Fill in:
  - **Name**: Participant's name (required)
  - **WhatsApp Number**: Optional - only needed if you want to send WhatsApp notifications. Include country code (e.g., +33612345678)
  - **Gift Preferences**: Optional (e.g., "Books, tech gadgets, board games")
- Add at least 2 participants

### 3. Generate Pairings
- Once you have 2+ participants, click "Generate Pairings"
- The app will randomly assign who gives to whom
- Each person gives to exactly one other person
- No one can give a gift to themselves

### 4. Send WhatsApp Notifications
**Using WhatsApp Web (default):**
- Click "Send WhatsApp" next to each pairing
- WhatsApp Web/App will open with the message pre-filled
- Review the message and click "Send" in WhatsApp

**Using Business API (if configured):**
- Click "Send WhatsApp" next to each pairing
- The message is sent automatically
- Check the "Status" column to see if it was sent

### 5. Track Progress
- Visit the Dashboard to see all exchanges and pairings
- See who has been notified (message_sent status)
- Regenerate pairings if needed (before sending messages!)

## Deployment

### Environment Variables for Production

```bash
# Required
SECRET_KEY_BASE=your_secret_key_here

# Optional WhatsApp Business API
WHATSAPP_METHOD=business_api
WHATSAPP_API_KEY=your_access_token
WHATSAPP_API_URL=https://graph.facebook.com/v18.0
WHATSAPP_PHONE_NUMBER_ID=your_phone_id
```

### Deploying to Heroku

```bash
heroku create your-secret-santa-app
heroku addons:create heroku-postgresql:mini
git push heroku main
heroku run rails db:migrate
heroku config:set WHATSAPP_METHOD=web
```

### Deploying with Kamal (Docker)

The app comes with Kamal configuration:

```bash
# Setup Kamal
kamal setup

# Deploy
kamal deploy
```

## Development

### Running tests
```bash
rails test
```

### Code quality
```bash
# Rubocop (linting)
bundle exec rubocop

# Brakeman (security)
bundle exec brakeman

# Bundler Audit (dependency security)
bundle exec bundler-audit
```

### Database

The app uses SQLite3 by default (suitable for small to medium deployments).

For production with more users, consider PostgreSQL:

```ruby
# Gemfile
gem 'pg'
```

```yaml
# config/database.yml
production:
  adapter: postgresql
  database: secret_santa_production
  # ...
```

## Troubleshooting

### WhatsApp messages not sending

**If using Web method:**
- Ensure phone numbers include country code (e.g., +1, +33, +44)
- Check that WhatsApp is installed on the user's device
- Verify the phone number format is correct

**If using Business API:**
- Check your API credentials in `.env` or `config/whatsapp.yml`
- Verify your access token is still valid (they expire!)
- Check Meta Business Suite for API errors
- Ensure recipient's number is verified for testing
- Check Rails logs: `tail -f log/development.log`

### Pairing generation fails
- Ensure you have at least 2 participants
- If you get stuck with odd numbers, the algorithm handles it gracefully

### Styling not loading
```bash
rails tailwindcss:build
```

## Contributing

1. Fork the repository
2. Create a feature branch (`git checkout -b feature/amazing-feature`)
3. Commit your changes (`git commit -m 'Add amazing feature'`)
4. Push to the branch (`git push origin feature/amazing-feature`)
5. Open a Pull Request

## License

This project is licensed under the MIT License.

## Support

For issues and questions:
- Create an issue in the GitHub repository
- Check existing issues for solutions

## Credits

Built with:
- [Ruby on Rails](https://rubyonrails.org/)
- [TailwindCSS](https://tailwindcss.com/)
- [anyway_config](https://github.com/palkan/anyway_config)
- [WhatsApp Business API](https://developers.facebook.com/docs/whatsapp)

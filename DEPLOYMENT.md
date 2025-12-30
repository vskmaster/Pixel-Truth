# PixelTruth - Deployment Guide

## Local Development

### Prerequisites
- Node.js 18+
- Python 3.8+
- pip
- npm or yarn

### Setup & Run

1. **Clone the repository**
```bash
git clone <repository-url>
cd PixelTruth
```

2. **Frontend Setup**
```bash
cd frontend
npm install
npm run dev
```
Frontend runs at http://localhost:3000

3. **Backend Setup** (in a new terminal)
```bash
cd backend
pip install -r requirements.txt
python app.py
```
Backend runs at http://localhost:5000

## Docker Deployment

### Prerequisites
- Docker
- Docker Compose

### Build and Run

```bash
# Build and start all services
docker-compose up --build

# Run in background
docker-compose up -d

# View logs
docker-compose logs -f

# Stop services
docker-compose down
```

Access at http://localhost

## Cloud Deployment Options

### Option 1: Vercel + Railway

**Frontend (Vercel):**
1. Push code to GitHub
2. Import project in Vercel
3. Build command: `cd frontend && npm run build`
4. Output directory: `frontend/dist`
5. Set environment: `VITE_API_URL=https://your-backend.railway.app`

**Backend (Railway):**
1. Create new project on Railway
2. Connect GitHub repository
3. Select Python environment
4. Set start command: `gunicorn -w 4 -b 0.0.0.0:5000 app:app`
5. Set environment: `FLASK_ENV=production`

### Option 2: Heroku

**Backend:**
```bash
# Install Heroku CLI
# Login to Heroku
heroku login

# Create app
heroku create pixeltruth-api

# Deploy
git subtree push --prefix backend heroku main
```

Create `Procfile`:
```
web: gunicorn -w 4 -b 0.0.0.0:$PORT app:app
```

### Option 3: AWS / DigitalOcean / Linode

**Using Docker:**
1. Create EC2/Droplet instance
2. Install Docker and Docker Compose
3. Clone repository
4. Run: `docker-compose up -d`
5. Configure domain and SSL with Nginx

**SSL Certificate (Let's Encrypt):**
```bash
sudo certbot certonly --standalone -d yourdomain.com
# Update nginx.conf with SSL paths
```

### Option 4: Netlify Functions + Backend API

**Frontend:**
1. Deploy to Netlify
2. Connect GitHub repository
3. Build command: `npm run build`
4. Publish directory: `dist`

**Backend:**
1. Deploy to any backend hosting (Railway, Heroku, etc.)
2. Set API URL environment variable

## Environment Variables

### Frontend (.env)
```
VITE_API_URL=https://your-backend-url
```

### Backend (.env)
```
FLASK_ENV=production
FLASK_DEBUG=False
MAX_CONTENT_LENGTH=52428800
```

## Performance Optimization

1. **Frontend:**
   - Enable gzip compression
   - Use CDN for static assets
   - Minify and bundle code (Vite handles this)
   - Cache busting for assets

2. **Backend:**
   - Use gunicorn with multiple workers
   - Enable caching headers
   - Implement rate limiting
   - Use CDN for image uploads

## Monitoring & Logging

### Frontend
- Use Sentry for error tracking
- Google Analytics for user analytics
- Lighthouse CI for performance

### Backend
- Log API requests
- Monitor CPU/Memory usage
- Set up alerts for errors
- Track response times

## Database (Optional)

To add database support:
1. Install: `pip install sqlalchemy psycopg2-binary`
2. Create models in `app.py`
3. Add migration scripts
4. Update API endpoints

## Security Checklist

- [ ] Enable HTTPS/SSL
- [ ] Set CORS properly
- [ ] Validate file uploads
- [ ] Implement rate limiting
- [ ] Add authentication (if needed)
- [ ] Use environment variables for secrets
- [ ] Keep dependencies updated
- [ ] Add security headers
- [ ] Implement CSRF protection
- [ ] Regular security audits

## Scaling

1. **Load Balancing:** Use Nginx, HAProxy, or AWS ALB
2. **Caching:** Implement Redis for session/data caching
3. **Database:** Add PostgreSQL for persistent storage
4. **Queue:** Use Celery for async image processing
5. **Storage:** Use S3 for image uploads

## Troubleshooting

### CORS Issues
- Check backend CORS configuration
- Verify API URL in frontend
- Check browser console for errors

### Image Upload Issues
- Check file size limits
- Verify allowed file types
- Check uploads folder permissions

### Performance Issues
- Enable gzip compression
- Reduce image size limits
- Optimize database queries
- Use caching

### SSL Issues
- Verify certificate validity
- Check certificate chain
- Update Nginx configuration

## Support

For issues or questions:
1. Check logs: `docker-compose logs`
2. Review error messages
3. Check API endpoints with curl/Postman
4. Test with simple image first

## License

© 2025 PixelTruth. All rights reserved.

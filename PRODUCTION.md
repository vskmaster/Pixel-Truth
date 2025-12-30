# Production Checklist & Best Practices

## Pre-Deployment Checklist

### Frontend
- [ ] Run `npm run build` and verify no errors
- [ ] Test production build locally with `npm run preview`
- [ ] Check Lighthouse scores (aim for 90+)
- [ ] Verify all links work
- [ ] Test on mobile devices
- [ ] Check console for warnings/errors
- [ ] Verify favicon loads
- [ ] Test social sharing (meta tags)
- [ ] Check page load times
- [ ] Verify analytics integration

### Backend
- [ ] Test all API endpoints
- [ ] Verify error handling
- [ ] Check file upload limits
- [ ] Test with large files
- [ ] Verify CORS configuration
- [ ] Check rate limiting (if implemented)
- [ ] Test database connections (if applicable)
- [ ] Verify logging works
- [ ] Check memory usage
- [ ] Load test with multiple requests

### Security
- [ ] Enable HTTPS/SSL
- [ ] Set secure CORS headers
- [ ] Validate all file uploads
- [ ] Sanitize user inputs
- [ ] Remove debug mode in production
- [ ] Use environment variables for secrets
- [ ] Implement rate limiting
- [ ] Enable CSRF protection
- [ ] Add security headers (CSP, X-Frame-Options, etc.)
- [ ] Keep dependencies updated

### Performance
- [ ] Enable gzip compression
- [ ] Minify CSS and JavaScript
- [ ] Optimize images
- [ ] Implement caching headers
- [ ] Use CDN for static assets
- [ ] Enable browser caching
- [ ] Monitor API response times
- [ ] Set up performance monitoring
- [ ] Use lazy loading for components
- [ ] Optimize database queries

### Monitoring & Logging
- [ ] Set up error tracking (Sentry)
- [ ] Enable application logging
- [ ] Set up performance monitoring
- [ ] Create dashboards
- [ ] Set up alerts
- [ ] Monitor uptime
- [ ] Track user analytics
- [ ] Monitor server resources
- [ ] Create backup strategy
- [ ] Document runbooks

## Environment Configuration

### Production Variables

**Backend (.env):**
```
FLASK_ENV=production
FLASK_DEBUG=False
LOG_LEVEL=INFO
MAX_CONTENT_LENGTH=52428800
```

**Frontend (.env.production):**
```
VITE_API_URL=https://api.yourdomain.com
VITE_APP_NAME=PixelTruth
```

## Deployment Strategies

### Blue-Green Deployment
1. Deploy new version to "green" environment
2. Test thoroughly
3. Switch traffic to green
4. Keep blue as fallback

### Canary Deployment
1. Deploy to small percentage of users
2. Monitor metrics
3. Gradually increase percentage
4. Rollback if issues detected

### Rolling Deployment
1. Update servers one at a time
2. Maintain availability
3. Gradually increase new version
4. Quick rollback if needed

## Scaling Guidelines

### Vertical Scaling
- Increase server resources (CPU, RAM)
- Suitable for gradual growth
- Simpler but has limits

### Horizontal Scaling
- Add more servers
- Use load balancing
- Distribute database
- Better for large growth

### Database Scaling
- Read replicas for read-heavy workloads
- Write to primary, read from replicas
- Implement caching layer
- Consider database sharding

## Backup Strategy

### Daily Backups
```bash
# Database backup
pg_dump database_name > backup_$(date +%Y%m%d).sql

# Upload storage backup
aws s3 sync uploads/ s3://bucket/uploads/
```

### Retention Policy
- Daily: Keep 7 days
- Weekly: Keep 4 weeks
- Monthly: Keep 12 months

## Disaster Recovery

### RTO (Recovery Time Objective)
- Aim for < 1 hour for critical systems
- Maintain hot standby
- Test recovery regularly

### RPO (Recovery Point Objective)
- Aim for < 15 minutes data loss
- Use continuous replication
- Implement transaction logs

## Monitoring Metrics

### Frontend
- Page load time
- First contentful paint
- Time to interactive
- Cumulative layout shift
- Error rate
- User sessions
- Conversion rate

### Backend
- API response time
- Error rate
- Uptime percentage
- Request throughput
- Memory usage
- CPU usage
- Database query time

### Business
- Daily active users
- Image analysis count
- Success rate
- User retention
- Revenue (if applicable)

## Security Headers

```nginx
# Add to Nginx configuration
add_header X-Frame-Options "SAMEORIGIN" always;
add_header X-Content-Type-Options "nosniff" always;
add_header X-XSS-Protection "1; mode=block" always;
add_header Referrer-Policy "no-referrer-when-downgrade" always;
add_header Content-Security-Policy "default-src 'self' http: https: data: blob: 'unsafe-inline'" always;
```

## Rate Limiting

```python
# In Flask app
from flask_limiter import Limiter
from flask_limiter.util import get_remote_address

limiter = Limiter(
    app=app,
    key_func=get_remote_address,
    default_limits=["200 per day", "50 per hour"]
)

@app.route('/api/analyze', methods=['POST'])
@limiter.limit("10 per minute")
def analyze():
    # endpoint code
    pass
```

## Caching Strategy

### Browser Caching
```nginx
location ~* \.(js|css|png|jpg|jpeg|gif|svg)$ {
    expires 30d;
    add_header Cache-Control "public, immutable";
}
```

### Server-Side Caching
```python
from functools import lru_cache
import redis

# Using Redis
cache = redis.Redis(host='localhost', port=6379)

@app.route('/api/analyze')
def analyze():
    cache_key = f"analysis_{image_hash}"
    result = cache.get(cache_key)
    if result:
        return json.loads(result)
    # analyze image
    cache.setex(cache_key, 3600, json.dumps(result))
    return result
```

## Database Optimization

### Indexes
```sql
CREATE INDEX idx_user_id ON images(user_id);
CREATE INDEX idx_created_at ON images(created_at);
```

### Query Optimization
- Use EXPLAIN to analyze queries
- Avoid N+1 queries
- Use connection pooling
- Implement pagination

## CI/CD Pipeline

### GitHub Actions Example
```yaml
name: Deploy
on: [push]
jobs:
  build:
    runs-on: ubuntu-latest
    steps:
      - uses: actions/checkout@v3
      - name: Build & Test
        run: npm run build
      - name: Deploy
        run: ./deploy.sh
```

## Incident Response

### On-Call Guide
1. Check status page
2. Check error logs
3. Check metrics/dashboards
4. Identify root cause
5. Apply fix or rollback
6. Monitor recovery
7. Document incident

### Communication
- Update status page immediately
- Notify stakeholders
- Provide updates every 15 minutes
- Post-mortem after recovery

## Cost Optimization

- Use auto-scaling
- Optimize database size
- Cleanup old files
- Use caching to reduce API calls
- Monitor resource usage
- Right-size server capacity

## Compliance

- GDPR compliance (data deletion)
- CCPA compliance (privacy policy)
- SOC 2 compliance (security)
- HIPAA compliance (if healthcare)
- PCI DSS (if payments)

---

For more details, see [DEPLOYMENT.md](DEPLOYMENT.md) and [DEVELOPMENT.md](DEVELOPMENT.md)

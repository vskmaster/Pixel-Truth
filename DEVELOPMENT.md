# Development Guide

## Project Architecture

### Frontend Structure
```
frontend/src/
├── App.jsx              # Main app component with routing
├── main.jsx             # Entry point
├── components/
│   ├── Navigation.jsx   # Header with navigation
│   ├── Footer.jsx       # Footer component
│   ├── ParticlesBackground.jsx  # Animated particles
│   └── ImageUploader.jsx        # Main upload component
├── pages/
│   ├── Home.jsx        # Landing page
│   ├── Detector.jsx    # Image analysis page
│   └── HowItWorks.jsx  # How it works page
├── utils/
│   └── api.js          # API client utilities
└── styles/
    └── globals.css     # Global styles and animations
```

### Backend Structure
```
backend/
├── app.py              # Flask app with routes
├── requirements.txt    # Python dependencies
├── Dockerfile         # Docker configuration
└── uploads/           # Temporary file storage
```

## Key Features Implementation

### 1. Image Upload with Drag & Drop
- Files component: [ImageUploader.jsx](frontend/src/components/ImageUploader.jsx)
- Handles file validation, preview, and upload
- Drag and drop with visual feedback

### 2. API Integration
- File: [api.js](frontend/src/utils/api.js)
- Axios client with error handling
- Handles multipart form data

### 3. Animations
- Framer Motion for animations
- CSS keyframes for custom animations
- Particle background component

### 4. Responsive Design
- Tailwind CSS with responsive utilities
- Mobile-first approach
- Breakpoints: sm (640px), md (768px), lg (1024px)

## Adding Features

### Add a New Page
1. Create component in `frontend/src/pages/`
2. Import in `App.jsx`
3. Add route in Router
4. Add navigation link in `Navigation.jsx`

### Add API Endpoint
1. Create function in `backend/app.py`
2. Add route decorator: `@app.route('/endpoint', methods=['GET', 'POST'])`
3. Return JSON response
4. Call from frontend using `api.js`

### Customize Styling
- Edit `frontend/tailwind.config.js` for colors and fonts
- Edit `frontend/src/styles/globals.css` for global styles
- Use Tailwind classes in components

## Testing

### Frontend
```bash
cd frontend
npm run dev
# Open http://localhost:3000
```

### Backend
```bash
cd backend
python app.py
# Test with: curl http://localhost:5000/health
```

### Image Upload Flow
1. Select/drag image
2. See preview
3. Click analyze
4. Wait for result
5. View confidence score

## API Documentation

### POST /analyze
Upload and analyze image

**Request:**
```
Content-Type: multipart/form-data
- image: image file (PNG, JPG, JPEG)

Max size: 50MB
```

**Response:**
```json
{
  "prediction": "AI" | "Real",
  "confidence": 0.95,
  "image_preview": "base64 encoded image",
  "timestamp": "ISO format timestamp",
  "features": {
    "entropy": float,
    "edge_density": float,
    "color_distribution": float,
    "artifact_score": float
  }
}
```

### GET /health
Health check

**Response:**
```json
{
  "status": "healthy",
  "timestamp": "ISO format timestamp"
}
```

## Performance Tips

1. **Frontend:**
   - Code splitting with React.lazy
   - Image optimization
   - Minify CSS/JS
   - Use CDN for assets

2. **Backend:**
   - Image resizing before processing
   - Caching results
   - Async processing for large files
   - Connection pooling

## Best Practices

1. Keep components small and reusable
2. Use meaningful variable names
3. Add comments for complex logic
4. Test before deploying
5. Use environment variables for config
6. Monitor errors and logs
7. Regular backups
8. Update dependencies regularly

## Common Issues

**Image fails to upload:**
- Check file size (max 50MB)
- Check file type (PNG, JPG, JPEG only)
- Check backend is running
- Check CORS configuration

**Styling issues:**
- Clear browser cache
- Check Tailwind is compiled
- Verify class names
- Check responsive breakpoints

**API errors:**
- Check backend logs
- Verify API URL
- Test with curl
- Check CORS headers

## Resources

- [React Documentation](https://react.dev)
- [Tailwind CSS](https://tailwindcss.com)
- [Framer Motion](https://www.framer.com/motion)
- [Flask Documentation](https://flask.palletsprojects.com)
- [Vite Documentation](https://vitejs.dev)

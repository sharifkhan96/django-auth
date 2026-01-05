# Django + React Authentication System

A modern, full-stack authentication application built with Django REST Framework backend and React frontend, featuring a beautiful UI/UX for login and signup functionality.

## 🚀 Features

- **User Registration**: Sign up with username, email, password, and optional name fields
- **User Login**: Secure authentication with session management
- **Protected Routes**: Dashboard accessible only to authenticated users
- **Beautiful UI/UX**: Modern gradient design with smooth animations
- **Responsive Design**: Works on desktop and mobile devices
- **Error Handling**: User-friendly error messages for validation

## 📋 Prerequisites

- Python 3.8+ (check with `python3 --version`)
- Node.js 14+ and npm (check with `node --version` and `npm --version`)
- Ubuntu OS (or any Linux distribution)

## 🛠️ Installation & Setup

### 1. Clone/Navigate to the Project

```bash
cd /home/khan/Downloads/websites_mgmt/django-auth
```

### 2. Set Up Python Virtual Environment

```bash
# Create virtual environment
python3 -m venv venv

# Activate virtual environment
source venv/bin/activate

# Install Python dependencies
pip install -r requirements.txt
```

### 3. Set Up Django Backend

```bash
# Navigate to backend directory
cd backend

# Run migrations
python manage.py migrate

# Create a superuser (optional, for admin access)
python manage.py createsuperuser

# Start Django development server
python manage.py runserver
```

The backend will run on `http://localhost:8000`

### 4. Set Up React Frontend

Open a new terminal window:

```bash
# Navigate to frontend directory
cd /home/khan/Downloads/websites_mgmt/django-auth/frontend

# Install npm dependencies
npm install

# Start React development server
npm start
```

The frontend will run on `http://localhost:3000`

## 📁 Project Structure

```
django-auth/
├── backend/
│   ├── accounts/          # Authentication app
│   │   ├── views.py       # API views (login, signup, logout)
│   │   ├── serializers.py # Data serialization
│   │   ├── urls.py        # URL routing
│   │   └── models.py      # Database models
│   ├── config/            # Django settings
│   │   ├── settings.py    # Main configuration
│   │   └── urls.py        # Root URL config
│   └── manage.py          # Django management script
├── frontend/
│   ├── src/
│   │   ├── components/    # React components
│   │   │   ├── Login.js
│   │   │   ├── Signup.js
│   │   │   └── Dashboard.js
│   │   ├── context/       # React context
│   │   │   └── AuthContext.js
│   │   └── App.js         # Main app component
│   └── package.json       # Node dependencies
├── requirements.txt       # Python dependencies
└── README.md             # This file
```

## 🔌 API Endpoints

### Authentication Endpoints

All endpoints are prefixed with `/api/auth/`

- **POST `/api/auth/register/`** - Register a new user
  ```json
  {
    "username": "user123",
    "email": "user@example.com",
    "password": "securepass123",
    "password_confirm": "securepass123",
    "first_name": "John",
    "last_name": "Doe"
  }
  ```

- **POST `/api/auth/login/`** - Login user
  ```json
  {
    "username": "user123",
    "password": "securepass123"
  }
  ```

- **POST `/api/auth/logout/`** - Logout user (requires authentication)

- **GET `/api/auth/user/`** - Get current user info (requires authentication)

## 📚 Documentation References

### Django & Django REST Framework
- [Django Documentation](https://docs.djangoproject.com/en/4.2/)
- [Django REST Framework](https://www.django-rest-framework.org/)
- [Django Authentication](https://docs.djangoproject.com/en/4.2/topics/auth/)
- [Django CORS Headers](https://github.com/adamchainz/django-cors-headers)

### React
- [React Documentation](https://react.dev/)
- [React Router](https://reactrouter.com/)
- [Axios HTTP Client](https://axios-http.com/)

## 🎨 UI/UX Features

- **Gradient Background**: Beautiful purple gradient background
- **Smooth Animations**: Slide-up animations for form cards
- **Form Validation**: Real-time validation with helpful error messages
- **Responsive Design**: Mobile-friendly layout
- **Loading States**: Visual feedback during API calls
- **Protected Routes**: Automatic redirection based on auth status

## 🔒 Security Notes

⚠️ **Important for Production:**

1. Change `SECRET_KEY` in `backend/config/settings.py`
2. Set `DEBUG = False` in production
3. Configure proper `ALLOWED_HOSTS`
4. Use environment variables for sensitive data
5. Implement CSRF token handling properly
6. Use HTTPS in production
7. Consider using JWT tokens instead of session auth for scalability

## 🧪 Testing the Application

1. **Register a new user:**
   - Go to `http://localhost:3000/signup`
   - Fill in the form and submit

2. **Login:**
   - Go to `http://localhost:3000/login`
   - Use your credentials

3. **Access Dashboard:**
   - After login, you'll be redirected to `/dashboard`
   - View your user information

4. **Logout:**
   - Click the logout button in the dashboard

## 🐛 Troubleshooting

### Backend Issues

- **Port 8000 already in use:**
  ```bash
  python manage.py runserver 8001
  ```
  Then update `CORS_ALLOWED_ORIGINS` in `settings.py`

- **Migration errors:**
  ```bash
  python manage.py makemigrations
  python manage.py migrate
  ```

### Frontend Issues

- **Port 3000 already in use:**
  ```bash
  PORT=3001 npm start
  ```

- **Module not found errors:**
  ```bash
  rm -rf node_modules package-lock.json
  npm install
  ```

- **CORS errors:**
  - Ensure backend is running
  - Check `CORS_ALLOWED_ORIGINS` in `backend/config/settings.py`

## 📝 License

This project is open source and available for educational purposes.

## 🤝 Contributing

Feel free to submit issues and enhancement requests!

---

**Built with ❤️ using Django and React**


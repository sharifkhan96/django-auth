# Quick Start Guide

## 🚀 Fast Setup (Automated)

Run the setup script:
```bash
./setup.sh
```

## 🚀 Manual Setup

### 1. Backend Setup

```bash
# Create and activate virtual environment
python3 -m venv venv
source venv/bin/activate

# Install dependencies
pip install -r requirements.txt

# Setup database
cd backend
python manage.py migrate

# (Optional) Create admin user
python manage.py createsuperuser

# Start server
python manage.py runserver
```

Backend runs on: `http://localhost:8000`

### 2. Frontend Setup

Open a **new terminal**:

```bash
cd frontend
npm install
npm start
```

Frontend runs on: `http://localhost:3000`

## ✅ Verify Installation

1. Open `http://localhost:3000` in your browser
2. Click "Sign up" to create an account
3. Fill in the registration form
4. You'll be redirected to the dashboard after successful registration

## 📝 Testing Credentials

After creating a user, you can:
- Logout and login again
- Test protected routes
- View your user information in the dashboard

## 🔧 Troubleshooting

### Virtual Environment Not Activating?
```bash
source venv/bin/activate
```

### Port Already in Use?
- Backend: `python manage.py runserver 8001`
- Frontend: `PORT=3001 npm start`

### Module Not Found?
- Backend: `pip install -r requirements.txt`
- Frontend: `npm install`

## 📚 Next Steps

- Check `README.md` for detailed documentation
- Explore the API endpoints at `http://localhost:8000/api/auth/`
- Customize the UI in `frontend/src/components/`


// Authentication JavaScript

document.addEventListener('DOMContentLoaded', function () {
    // Check if already logged in
    if (isAuthenticated() && window.location.pathname.includes('login.html')) {
        window.location.href = 'dashboard.html';
        return;
    }

    const loginForm = document.getElementById('login-form');
    if (loginForm) {
        loginForm.addEventListener('submit', handleLogin);
    }
});

async function handleLogin(event) {
    event.preventDefault();

    const username = document.getElementById('username').value;
    const password = document.getElementById('password').value;
    const errorAlert = document.getElementById('error-alert');
    const loginButton = event.target.querySelector('button[type="submit"]');
    const loginText = document.getElementById('login-text');
    const loginSpinner = document.getElementById('login-spinner');

    // Hide previous errors
    errorAlert.classList.add('d-none');

    // Show loading state
    loginButton.disabled = true;
    loginText.classList.add('d-none');
    loginSpinner.classList.remove('d-none');

    try {
        const response = await fetch(`${API_BASE_URL}/auth/login`, {
            method: 'POST',
            headers: {
                'Content-Type': 'application/json',
            },
            body: JSON.stringify({ username, password }),
        });

        const data = await response.json();

        if (!response.ok) {
            throw new Error(data.message || 'Login failed');
        }

        // Store token and user info
        setToken(data.token);
        setUser({
            id: data.id,
            username: data.username,
            email: data.email,
            fullName: data.fullName,
            role: data.role
        });

        // Redirect to dashboard
        window.location.href = 'dashboard.html';

    } catch (error) {
        console.error('Login error:', error);
        errorAlert.textContent = error.message;
        errorAlert.classList.remove('d-none');

        // Reset button state
        loginButton.disabled = false;
        loginText.classList.remove('d-none');
        loginSpinner.classList.add('d-none');
    }
}

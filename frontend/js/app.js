// College ERP - Core Application JavaScript

// API Configuration
const API_BASE_URL = 'http://localhost:8080/api';

// Token Management
function getToken() {
    return localStorage.getItem('token');
}

function setToken(token) {
    localStorage.setItem('token', token);
}

function removeToken() {
    localStorage.removeItem('token');
    localStorage.removeItem('user');
}

function getUser() {
    const userStr = localStorage.getItem('user');
    return userStr ? JSON.parse(userStr) : null;
}

function setUser(user) {
    localStorage.setItem('user', JSON.stringify(user));
}

// Check if user is authenticated
function isAuthenticated() {
    return getToken() !== null;
}

// Redirect to login if not authenticated
function requireAuth() {
    if (!isAuthenticated()) {
        window.location.href = 'login.html';
        return false;
    }
    return true;
}

// Logout function
function logout() {
    removeToken();
    window.location.href = 'login.html';
}

// API Request Helper
async function apiRequest(endpoint, options = {}) {
    const token = getToken();
    const config = {
        headers: {
            'Content-Type': 'application/json',
            ...(token && { 'Authorization': `Bearer ${token}` }),
            ...options.headers,
        },
        ...options,
    };

    try {
        const response = await fetch(`${API_BASE_URL}${endpoint}`, config);

        if (response.status === 401) {
            // Unauthorized - redirect to login
            logout();
            throw new Error('Session expired. Please login again.');
        }

        const data = await response.json();

        if (!response.ok) {
            throw new Error(data.message || 'An error occurred');
        }

        return data;
    } catch (error) {
        console.error('API Request Error:', error);
        throw error;
    }
}

// Show alert message
function showAlert(message, type = 'success', containerId = 'alert-container') {
    const container = document.getElementById(containerId);
    if (!container) return;

    const alertDiv = document.createElement('div');
    alertDiv.className = `alert alert-${type} alert-dismissible fade show`;
    alertDiv.role = 'alert';
    alertDiv.innerHTML = `
        ${message}
        <button type="button" class="btn-close" data-bs-dismiss="alert" aria-label="Close"></button>
    `;

    container.appendChild(alertDiv);

    // Auto dismiss after 5 seconds
    setTimeout(() => {
        alertDiv.remove();
    }, 5000);
}

// Show loading spinner
function showLoading() {
    const spinner = document.createElement('div');
    spinner.id = 'loading-spinner';
    spinner.className = 'spinner-overlay';
    spinner.innerHTML = '<div class="spinner-border text-light" role="status"></div>';
    document.body.appendChild(spinner);
}

// Hide loading spinner
function hideLoading() {
    const spinner = document.getElementById('loading-spinner');
    if (spinner) {
        spinner.remove();
    }
}

// Format date
function formatDate(dateString) {
    if (!dateString) return '-';
    const date = new Date(dateString);
    return date.toLocaleDateString('en-US', {
        year: 'numeric',
        month: 'short',
        day: 'numeric'
    });
}

// Format currency
function formatCurrency(amount) {
    return new Intl.NumberFormat('en-IN', {
        style: 'currency',
        currency: 'INR'
    }).format(amount);
}

// Pagination Helper
function createPagination(page, totalPages, onPageChange) {
    const paginationHTML = [];

    // Previous button
    paginationHTML.push(`
        <li class="page-item ${page === 0 ? 'disabled' : ''}">
            <a class="page-link" href="#" onclick="event.preventDefault(); ${page > 0 ? `${onPageChange}(${page - 1})` : ''}" aria-label="Previous">
                <span aria-hidden="true">&laquo;</span>
            </a>
        </li>
    `);

    // Page numbers
    for (let i = 0; i < totalPages; i++) {
        if (i === 0 || i === totalPages - 1 || (i >= page - 2 && i <= page + 2)) {
            paginationHTML.push(`
                <li class="page-item ${i === page ? 'active' : ''}">
                    <a class="page-link" href="#" onclick="event.preventDefault(); ${onPageChange}(${i})">${i + 1}</a>
                </li>
            `);
        } else if (i === page - 3 || i === page + 3) {
            paginationHTML.push('<li class="page-item disabled"><span class="page-link">...</span></li>');
        }
    }

    // Next button
    paginationHTML.push(`
        <li class="page-item ${page === totalPages - 1 ? 'disabled' : ''}">
            <a class="page-link" href="#" onclick="event.preventDefault(); ${page < totalPages - 1 ? `${onPageChange}(${page + 1})` : ''}" aria-label="Next">
                <span aria-hidden="true">&raquo;</span>
            </a>
        </li>
    `);

    return paginationHTML.join('');
}

// Update user info in navbar
function updateUserInfo() {
    const user = getUser();
    const userInfoElement = document.getElementById('user-info');
    if (userInfoElement && user) {
        userInfoElement.textContent = `${user.fullName} (${user.role})`;
    }
}

// Initialize on page load
document.addEventListener('DOMContentLoaded', function () {
    // Update user info in navbar
    if (document.getElementById('user-info')) {
        updateUserInfo();
    }
});

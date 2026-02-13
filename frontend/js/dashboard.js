// Dashboard JavaScript

document.addEventListener('DOMContentLoaded', function () {
    // Require authentication
    if (!requireAuth()) return;

    // Load dashboard statistics
    loadDashboardStats();
});

async function loadDashboardStats() {
    try {
        showLoading();
        const stats = await apiRequest('/dashboard/stats');

        // Update statistics cards
        document.getElementById('total-students').textContent = stats.totalStudents || 0;
        document.getElementById('total-staff').textContent = stats.totalStaff || 0;
        document.getElementById('total-departments').textContent = stats.totalDepartments || 0;
        document.getElementById('total-courses').textContent = stats.totalCourses || 0;

        // Update financial overview
        document.getElementById('total-collected').textContent = formatCurrency(stats.totalCollectedFees || 0);
        document.getElementById('total-pending').textContent = formatCurrency(stats.totalPendingFees || 0);
        document.getElementById('paid-count').textContent = stats.paidFeeCount || 0;
        document.getElementById('pending-count').textContent = stats.pendingFeeCount || 0;

        // Create fee chart
        createFeeChart(stats);

        hideLoading();
    } catch (error) {
        console.error('Error loading dashboard stats:', error);
        hideLoading();
        showAlert('Failed to load dashboard statistics: ' + error.message, 'danger', 'stats-container');
    }
}

function createFeeChart(stats) {
    const ctx = document.getElementById('feeChart');
    if (!ctx) return;

    new Chart(ctx, {
        type: 'doughnut',
        data: {
            labels: ['Collected', 'Pending'],
            datasets: [{
                data: [
                    stats.totalCollectedFees || 0,
                    stats.totalPendingFees || 0
                ],
                backgroundColor: [
                    'rgba(25, 135, 84, 0.8)',
                    'rgba(220, 53, 69, 0.8)'
                ],
                borderColor: [
                    'rgba(25, 135, 84, 1)',
                    'rgba(220, 53, 69, 1)'
                ],
                borderWidth: 2
            }]
        },
        options: {
            responsive: true,
            maintainAspectRatio: true,
            plugins: {
                legend: {
                    position: 'bottom',
                },
                tooltip: {
                    callbacks: {
                        label: function (context) {
                            let label = context.label || '';
                            if (label) {
                                label += ': ';
                            }
                            label += formatCurrency(context.parsed);
                            return label;
                        }
                    }
                }
            }
        }
    });
}

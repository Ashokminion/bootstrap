// Students Management JavaScript

let currentPage = 0;
let studentModal;

document.addEventListener('DOMContentLoaded', function () {
    if (!requireAuth()) return;

    studentModal = new bootstrap.Modal(document.getElementById('studentModal'));
    loadStudents();
    loadDepartments();
    loadCourses();
});

async function loadStudents(page = 0) {
    try {
        showLoading();
        const response = await apiRequest(`/students?page=${page}&size=10`);

        displayStudents(response.content);
        displayPagination(response);
        currentPage = page;

        hideLoading();
    } catch (error) {
        console.error('Error loading students:', error);
        hideLoading();
        showAlert('Failed to load students: ' + error.message, 'danger');
    }
}

async function searchStudents() {
    const query = document.getElementById('search-input').value;
    if (!query) {
        loadStudents();
        return;
    }

    try {
        showLoading();
        const response = await apiRequest(`/students/search?query=${query}&page=0&size=10`);
        displayStudents(response.content);
        displayPagination(response);
        hideLoading();
    } catch (error) {
        console.error('Error searching students:', error);
        hideLoading();
        showAlert('Failed to search students: ' + error.message, 'danger');
    }
}

function displayStudents(students) {
    const tbody = document.getElementById('students-tbody');

    if (students.length === 0) {
        tbody.innerHTML = '<tr><td colspan="7" class="text-center">No students found</td></tr>';
        return;
    }

    tbody.innerHTML = students.map(student => `
        <tr>
            <td>${student.rollNumber}</td>
            <td>${student.firstName} ${student.lastName}</td>
            <td>${student.email}</td>
            <td>${student.departmentName}</td>
            <td>Year ${student.year}${student.section ? ' - ' + student.section : ''}</td>
            <td>
                <span class="badge ${student.active ? 'bg-success' : 'bg-danger'}">
                    ${student.active ? 'Active' : 'Inactive'}
                </span>
            </td>
            <td>
                <div class="btn-group btn-group-sm">
                    <button class="btn btn-outline-primary" onclick="viewStudent(${student.id})" title="View">
                        <i class="bi bi-eye"></i>
                    </button>
                    <button class="btn btn-outline-warning" onclick="editStudent(${student.id})" title="Edit">
                        <i class="bi bi-pencil"></i>
                    </button>
                    <button class="btn btn-outline-danger" onclick="deleteStudent(${student.id})" title="Delete">
                        <i class="bi bi-trash"></i>
                    </button>
                </div>
            </td>
        </tr>
    `).join('');
}

function displayPagination(response) {
    const pagination = document.getElementById('pagination');
    pagination.innerHTML = createPagination(response.number, response.totalPages, 'loadStudents');
}

async function loadDepartments() {
    try {
        const departments = await apiRequest('/departments');
        const select = document.getElementById('departmentId');
        const filter = document.getElementById('department-filter');

        departments.forEach(dept => {
            select.innerHTML += `<option value="${dept.id}">${dept.name}</option>`;
            filter.innerHTML += `<option value="${dept.id}">${dept.name}</option>`;
        });
    } catch (error) {
        console.error('Error loading departments:', error);
    }
}

async function loadCourses() {
    try {
        const courses = await apiRequest('/courses');
        const select = document.getElementById('courseId');
        courses.forEach(course => {
            select.innerHTML += `<option value="${course.id}">${course.name}</option>`;
        });
    } catch (error) {
        console.error('Error loading courses:', error);
    }
}

function showAddModal() {
    document.getElementById('modal-title').textContent = 'Add Student';
    document.getElementById('student-form').reset();
    document.getElementById('student-id').value = '';
    studentModal.show();
}

async function editStudent(id) {
    try {
        const student = await apiRequest(`/students/${id}`);

        document.getElementById('modal-title').textContent = 'Edit Student';
        document.getElementById('student-id').value = student.id;
        document.getElementById('rollNumber').value = student.rollNumber;
        document.getElementById('firstName').value = student.firstName;
        document.getElementById('lastName').value = student.lastName;
        document.getElementById('email').value = student.email;
        document.getElementById('phone').value = student.phone || '';
        document.getElementById('dateOfBirth').value = student.dateOfBirth;
        document.getElementById('gender').value = student.gender;
        document.getElementById('address').value = student.address || '';
        document.getElementById('departmentId').value = student.departmentId;
        document.getElementById('courseId').value = student.courseId;
        document.getElementById('year').value = student.year;
        document.getElementById('section').value = student.section || '';
        document.getElementById('admissionDate').value = student.admissionDate;

        studentModal.show();
    } catch (error) {
        console.error('Error loading student:', error);
        showAlert('Failed to load student: ' + error.message, 'danger');
    }
}

async function saveStudent() {
    const form = document.getElementById('student-form');
    if (!form.checkValidity()) {
        form.reportValidity();
        return;
    }

    const studentId = document.getElementById('student-id').value;
    const data = {
        rollNumber: document.getElementById('rollNumber').value,
        firstName: document.getElementById('firstName').value,
        lastName: document.getElementById('lastName').value,
        email: document.getElementById('email').value,
        phone: document.getElementById('phone').value || null,
        dateOfBirth: document.getElementById('dateOfBirth').value,
        gender: document.getElementById('gender').value,
        address: document.getElementById('address').value || null,
        departmentId: parseInt(document.getElementById('departmentId').value),
        courseId: parseInt(document.getElementById('courseId').value),
        year: parseInt(document.getElementById('year').value),
        section: document.getElementById('section').value || null,
        admissionDate: document.getElementById('admissionDate').value
    };

    try {
        showLoading();

        if (studentId) {
            await apiRequest(`/students/${studentId}`, {
                method: 'PUT',
                body: JSON.stringify(data)
            });
            showAlert('Student updated successfully', 'success');
        } else {
            await apiRequest('/students', {
                method: 'POST',
                body: JSON.stringify(data)
            });
            showAlert('Student created successfully', 'success');
        }

        studentModal.hide();
        loadStudents(currentPage);
        hideLoading();
    } catch (error) {
        console.error('Error saving student:', error);
        hideLoading();
        showAlert('Failed to save student: ' + error.message, 'danger');
    }
}

async function deleteStudent(id) {
    if (!confirm('Are you sure you want to delete this student?')) {
        return;
    }

    try {
        showLoading();
        await apiRequest(`/students/${id}`, { method: 'DELETE' });
        showAlert('Student deleted successfully', 'success');
        loadStudents(currentPage);
        hideLoading();
    } catch (error) {
        console.error('Error deleting student:', error);
        hideLoading();
        showAlert('Failed to delete student: ' + error.message, 'danger');
    }
}

async function viewStudent(id) {
    try {
        const student = await apiRequest(`/students/${id}`);
        alert(`Student Details:\n\nName: ${student.firstName} ${student.lastName}\nRoll: ${student.rollNumber}\nEmail: ${student.email}\nDepartment: ${student.departmentName}\nCourse: ${student.courseName}`);
    } catch (error) {
        console.error('Error viewing student:', error);
        showAlert('Failed to load student details: ' + error.message, 'danger');
    }
}

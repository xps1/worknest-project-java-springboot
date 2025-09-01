<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html>
<head>
    <title>Create Task</title>
    <link rel="stylesheet" href="/css/style.css" />
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body>
    <div class="task-wrapper">
        <div class="task-border">
            <div class="task-container">
                <h2 class="auth-title">Create New Task</h2>
                <form method="post" action="/admin/tasks" class="task-form">
                    <div class="mb-3">
                        <label for="title" class="form-label">Title</label>
                        <input type="text" name="title" id="title" class="form-control" required />
                    </div>

                    <div class="mb-3">
                        <label for="description" class="form-label">Description</label>
                        <textarea name="description" id="description" rows="4" class="form-control"></textarea>
                    </div>

                    <div class="mb-3">
                        <label for="startDate" class="form-label">Start Date</label>
                        <input type="date" name="startDate" id="startDate" class="form-control" required />
                    </div>

                    <div class="mb-3">
                        <label for="dueDate" class="form-label">Due Date</label>
                        <input type="date" name="dueDate" id="dueDate" class="form-control" required />
                    </div>

                    <div class="mb-3">
                        <label class="form-label">Assign to Users</label>
                        <div class="form-check-group">
                            <c:forEach var="user" items="${users}">
                                <div class="form-check">
                                    <input type="checkbox" name="userIds" value="${user.userId}" class="form-check-input" id="user-${user.userId}" />
                                    <label class="form-check-label" for="user-${user.userId}">${user.username}</label>
                                </div>
                            </c:forEach>
                        </div>
                    </div>

                    <button type="submit" class="btn btn-success w-100">Create Task</button>
                </form>

                <div class="auth-link mt-3">
                    <a href="/admin/dashboard">Back to Dashboard</a>
                </div>
            </div>
        </div>
    </div>
</body>
</html>

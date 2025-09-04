<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>
<!DOCTYPE html>
<html>
<head>
    <title>Admin Dashboard</title>
    <link rel="stylesheet" href="/css/style.css" />
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body>

<header class="dashboard-header">
    <div class="dashboard-title">
        <img src="/images/admin.png" alt="Admin Icon" class="dashboard-avatar" />
        <h1>Admin Dashboard</h1>
    </div>
    <nav class="dashboard-nav">
        <a href="/admin/users" class="btn btn-warning btn-lg">Manage Users</a>
        <a href="/admin/tasks/new" class="btn btn-primary btn-lg">Create Task</a>
        <a href="/admin/comments" class="btn btn-info btn-lg">View Comments</a>
        <a href="/logout" class="btn btn-danger btn-lg">Logout</a>
    </nav>
</header>

<main class="dashboard-main">
    <section class="task-section">
        <h2>All Tasks</h2>
        <table class="task-table">
            <thead>
                <tr>
                    <th>Title</th>
                    <th>Assigned Users</th>
                    <th>Status</th>
                    <th>Due Date</th>
                    <th>Comment</th>
                </tr>
            </thead>
            <tbody>
                <c:forEach var="task" items="${tasks}">
                    <tr>
                        <td>${task.title}</td>
                        <td>
						    <c:forEach var="user" items="${task.users}">
						        <span class="admin-assigned-user">${user.username}</span>
						    </c:forEach>
						</td>
                        <td>${task.status}</td>
                        <td><fmt:formatDate value="${task.dueDateAsDate}" pattern="dd MMM yyyy" /></td>
                        <td>
                            <form method="post" action="/admin/comments" class="comment-form">
							    <input type="hidden" name="taskId" value="${task.taskId}" />
							    <input type="hidden" name="source" value="dashboard" />
							    <input type="text" name="message" placeholder="Add comment" required />
							    <button type="submit">Comment</button>
							</form>
                        </td>
                    </tr>
                </c:forEach>
            </tbody>
        </table>
    </section>
</main>

</body>
</html>
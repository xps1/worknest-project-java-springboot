<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>
<!DOCTYPE html>
<html>
<head>
    <title>User Dashboard</title>
    <link rel="stylesheet" href="/css/style.css" />
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body>

<header class="dashboard-header">
    <div class="dashboard-title">
        <img src="/images/user.png" alt="User Icon" class="dashboard-avatar" />
        <h1>User Dashboard</h1>
    </div>
    <nav>
        <a href="/logout" class="btn btn-danger btn-lg">Logout</a>
    </nav>
</header>

<main class="dashboard-main">
    <section class="task-section">
        <h2>Your Tasks</h2>
        <table class="task-table">
            <thead>
                <tr>
                    <th>Title</th>
                    <th>Status</th>
                    <th>Due Date</th>
                    <th>Update Status</th>
                    <th>Comment</th>
                </tr>
            </thead>
            <tbody>
                <c:forEach var="task" items="${tasks}">
                    <tr>
                        <td>${task.title}</td>
                        <td>${task.status}</td>
                        <td><fmt:formatDate value="${task.dueDateAsDate}" pattern="dd MMM yyyy" /></td>
                        <td>
                            <form method="post" action="/user/tasks/update" class="status-form">
                                <input type="hidden" name="taskId" value="${task.taskId}" />
                                <select name="status">
                                    <option value="IN_PROGRESS">In Progress</option>
                                    <option value="COMPLETED">Completed</option>
                                </select>
                                <button type="submit">Update</button>
                            </form>
                        </td>
                        <td>
                            <form method="post" action="/user/comments" class="comment-form">
                                <input type="hidden" name="taskId" value="${task.taskId}" />
                                <input type="text" name="message" placeholder="Add comment" required />
                                <button type="submit">Comment</button>
                            </form>
                        </td>
                    </tr>
                    <tr class="comment-row">
                        <td colspan="5">
                            <div class="comment-thread">
                                <c:forEach var="comment" items="${task.comments}">
                                    <div class="comment">
                                        <strong>${comment.user.username}
                                            <c:forEach var="role" items="${comment.user.roles}">
                                                <c:if test="${role.roleName == 'ADMIN'}">(Admin)</c:if>
                                            </c:forEach>
                                        :</strong> ${comment.message}
                                        <br/>
                                        <em><fmt:formatDate value="${comment.createdAtAsDate}" pattern="dd MMM yyyy, hh:mm a" /></em>
                                    </div>
                                </c:forEach>
                            </div>
                        </td>
                    </tr>
                </c:forEach>
            </tbody>
        </table>
    </section>
</main>

</body>
</html>
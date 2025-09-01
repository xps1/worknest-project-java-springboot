<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>
<!DOCTYPE html>
<html>
<head>
    <title>Task Comments</title>
    <link rel="stylesheet" href="/css/style.css" />
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body>
    <div class="commentview-header">
        <h1 class="commentview-title">Comments by Users</h1>
        <a href="/admin/dashboard" class="commentview-back btn btn-primary">Back to Dashboard</a>
    </div>

    <div class="commentview-main">
        <c:forEach var="task" items="${tasks}">
            <div class="commentview-task">
                <h3 class="commentview-task-title">Task: ${task.title}</h3>

                <div class="commentview-thread">
                    <c:forEach var="comment" items="${task.comments}">
                        <div class="commentview-comment">
                            <strong>${comment.user.username}
                                <c:forEach var="role" items="${comment.user.roles}">
                                    <c:if test="${role.roleName == 'ADMIN'}">(Admin)</c:if>
                                </c:forEach>
                            :</strong>
                            <p>${comment.message}</p>
                            <em><fmt:formatDate value="${comment.createdAtAsDate}" pattern="dd MMM yyyy, hh:mm a" /></em>
                        </div>
                    </c:forEach>
                </div>

                <form method="post" action="/admin/comments" class="commentview-form">
                    <input type="hidden" name="taskId" value="${task.taskId}" />
                    <input type="hidden" name="source" value="comments" />
                    <input type="text" name="message" placeholder="Add comment" required />
                    <button type="submit">Comment</button>
                </form>

                <hr class="commentview-divider"/>
            </div>
        </c:forEach>
    </div>
</body>
</html>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html>
<head>
    <title>User Management</title>
    <link rel="stylesheet" href="/css/style.css" />
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body>
    <div class="userlist-header">
        <h1 class="userlist-title">User List</h1>
        <a href="/admin/dashboard" class="userlist-back btn btn-primary">Back to Dashboard</a>
    </div>

    <div class="userlist-main">
        <table class="userlist-table">
            <thead>
                <tr>
                    <th>Username</th>
                    <th>Roles</th>
                    <th>Actions</th>
                </tr>
            </thead>
            <tbody>
                <c:forEach var="user" items="${users}">
                    <tr>
                        <td>${user.username}</td>
                        <td>
                            <c:forEach var="role" items="${user.roles}">
                                <span class="userlist-role">${role.roleName}</span>
                            </c:forEach>
                        </td>
                        <td>
                            <form method="post" action="/admin/users/delete">
                                <input type="hidden" name="userId" value="${user.userId}" />
                                <button type="submit" class="userlist-delete btn btn-danger btn-sm">Delete</button>
                            </form>
                        </td>
                    </tr>
                </c:forEach>
            </tbody>
        </table>
    </div>
</body>
</html>

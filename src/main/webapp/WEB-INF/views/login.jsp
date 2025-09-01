<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html>
<head>
    <title>Login</title>
    <link rel="stylesheet" href="/css/style.css" />
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.10.5/font/bootstrap-icons.css">
</head>
<body class="auth-body">

<div class="auth-wrapper">
	<div class="auth-border">
		<div class="auth-container">
		    <h2 class="auth-title">Login</h2>
		    <form method="post" action="/login" class="auth-form">
		        <div class="mb-3">
		            <label for="username" class="form-label">Username</label>
		            <input type="text" name="username" id="username" class="form-control" required />
		        </div>
				<div class="mb-3 password-wrapper">
				    <label for="password" class="form-label">Password</label>
				    <div class="position-relative">
				        <input type="password" name="password" id="login-password" class="form-control" required />
				        <button type="button" class="toggle-password" onclick="togglePassword('login-password', this)">
				            <i class="bi bi-eye"></i>
				        </button>
				    </div>
				</div>
		        <div class="d-grid">
		    		<button type="submit" class="btn btn-primary">Login</button>
				</div>
		    </form>
		    <p class="auth-link"><a href="/register">Don't have an account? Register</a></p>
		
		    <c:if test="${not empty error}">
		        <p class="auth-error">${error}</p>
		    </c:if>
		    
		    <c:if test="${not empty message}">
			    <p class="auth-success">${message}</p>
			</c:if>
		    
		</div>
	</div>
</div>

<script>
function togglePassword(inputId, button) {
    const input = document.getElementById(inputId);
    const icon = button.querySelector('i');
    const isPassword = input.type === "password";
    input.type = isPassword ? "text" : "password";
    icon.className = isPassword ? "bi bi-eye-slash" : "bi bi-eye";
}
</script>

</body>
</html>
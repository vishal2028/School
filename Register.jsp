<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>User Registration</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.css">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/register.css">
</head>

<body>
    <div class="container">
        <div class="form-container">
            <h2>User Registration</h2>
            <% if (request.getAttribute("error") != null) { %>
                <p class="error"><%= request.getAttribute("error") %></p>
            <% } %>
            <form id="registerForm" action="user" method="post">
                <input type="hidden" name="action" value="create">
				<div class="form-group mb-3">
                    <label for="fullName">Full Name:</label>
                    <div class="input-group">
                        <span class="input-group-text"><i class="bi bi-person-fill"></i></span>
                        <input type="text" class="form-control" id="fullName" name="fullName" required>
                    </div>
                </div>
                <div class="form-group mb-3">
                    <label for="username">Username:</label>
                    <div class="input-group">
                        <span class="input-group-text"><i class="bi bi-person-circle"></i></span>
                        <input type="text" class="form-control" id="username" name="username" required>
                    </div>
                </div>
                <div class="form-group mb-3">
                    <label for="passwordHash">Password:</label>
                    <div class="input-group">
                        <span class="input-group-text"><i class="bi bi-lock"></i></span>
                        <input type="password" class="form-control" id="passwordHash" name="passwordHash" required>
                    </div>
                </div>
				<button type="button" class="btn btn-primary" onclick="doSubmit()">Register</button>
            </form>
            <p class="mt-3"><a href="HomePage.jsp">Back to Login</a></p>
        </div>

            </div>


	<div class="position-fixed bottom-0 end-0 p-3" style="z-index: 11">
		<div id="successToast"
			class="toast align-items-center text-bg-success border-0"
			role="alert" aria-live="assertive" aria-atomic="true">
			<div class="d-flex">
				<div class="toast-body">User registered successfully!</div>
				<button type="button" class="btn-close btn-close-white me-2 m-auto"
					data-bs-dismiss="toast" aria-label="Close"></button>
			</div>
		</div>
	</div>
	</div>
    </div>

    <script src="https://code.jquery.com/jquery-3.6.0.min.js"></script>
   <!--  <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script> -->
   <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
   
   
    <script>
      
        $(document).ready(function() {
            loadUserList();
        });

         function doSubmit() {
           $("#errorMsg").html('');
            var fullName = $("#fullName").val().trim();
            var username = $("#username").val().trim();
            var password = $("#passwordHash").val().trim();
            var isValid = true;

            if (fullName === '') {
                $("#errorMsg").html("Full Name is required.").addClass("error");
                isValid = false;
            }
            if (username === '') {
                $("#errorMsg").html("Username is required.").addClass("error");
                isValid = false;
            }
            if (password === '') {
                $("#errorMsg").html("Password is required.").addClass("error");
                isValid = false;
            }

            if (isValid) {
                $.ajax({
                    url: 'user',
                    type: 'POST',
                    data: $('#registerForm').serialize(),
                    success: function(resp) {
                        if (resp.trim() === "success") {
                            loadUserList();
                            $('#registerForm')[0].reset();
                            var toastEl = document.getElementById('successToast');
                            var toast = new bootstrap.Toast(toastEl);
                            toast.show();
                        } else {
                            $("#errorMsg").html(resp).addClass("error");
                        }
                    },
                    error: function() {
                        $("#errorMsg").html("Server error occurred. Please try again.").addClass("error");
                    }
                });
            }
        } 
       
        function loadUserList() {
            $("#usersTblBody").html('<tr><td colspan="2" class="text-center">Loading...</td></tr>');
            $.ajax({
                url: 'userList', // Assume a servlet endpoint for user list
                type: 'GET',
                success: function(data) {
                    console.log("Fetched Users:", data);
                    allUsers = data || [];
                    $("#usersTblBody").empty();
                    if (allUsers.length > 0) {
                        allUsers.forEach(function(user) {
                            $("#usersTblBody").append(
                                '<tr><td>' + user.name + '</td><td>' + user.email + '</td></tr>'
                            );
                        });
                    } else {
                        var totalCols = $(".table thead th").length;
                        $("#usersTblBody").append(
                            '<tr><td colspan="' + totalCols + '" class="text-center text-danger"><b>No users found</b></td></tr>'
                        );
                    }
                },
               /*  error: function() {
                    alert('Error fetching user data');
                } */
            });
        }

       
        
    </script>
</body>
</html>

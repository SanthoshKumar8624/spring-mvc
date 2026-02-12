<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Edit User</title>
</head>
<body>
	<div align="center">

		<h1>Edit User</h1>
		<br>
		<br>

		<form action="update">
			<input type="hidden" name="id" value="${user.id }"> <label
				for="name">Name</label> <input type="text" value="${user.name }"
				id="name" name="name"><br>
			<br> <label for="age">Age</label> <input type="text" id="age"
				value="${user.age }" name="age"><br>
			<br> <label for="imageLink">Image</label> <input type="text"
				id="imageLink" value="${user.imageLink }" name="imageLink"><br>
			<br> <label for="mobile">Mobile</label> <input type="text"
				id="mobile" value="${user.mobile }" name="mobile"><br>
			<br> <label for="email">Email</label> <input type="text"
				id="email" value="${user.email }" name="email"><br>
			<br>

			<button>Submit</button>
			<a href="/spring-mvc"><button>Back</button></a>

		</form>
	</div>
</body>
</html>
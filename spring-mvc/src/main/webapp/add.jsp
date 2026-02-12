<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>
</head>
<body>
<div align="center">

<h1>Add User</h1>
<br><br>

	<form action="save">
		<label for="name">Name</label>
		<input type="text" id="name" name="name"><br><br>
		<label for="age">Age</label>
		<input type="text" id="age" name="age"><br><br>
		<label for="imageLink">Image</label>
		<input type="text" id="imageLink" name="imageLink"><br><br>
		<label for="mobile">Mobile</label>
		<input type="text" id="mobile" name="mobile"><br><br>
		<label for="email">Email</label>
		<input type="text" id="email" name="email"><br><br>
		
		<button>Submit</button>
		<a href="/spring-mvc"><button>Back</button></a>
	
	</form>
</div>
</body>
</html>
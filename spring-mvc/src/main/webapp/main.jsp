<%@page import="mvc.entity.User"%>
<%@page import="java.util.List"%>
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

		<h3>${message}</h3>
		<h1>User Management</h1>
		<br>
		<%
		List<User> users = (List<User>) request.getAttribute("users");
		%>
		<div>
			<table border="1px" cellpadding="20px" cellspacing="5px">
				<tr>
					<th align="center">Name</th>
					<th>Image</th>
					<th>Email</th>
					<th>Mobile</th>
					<th>Age</th>
					<th>Actions</th>
				</tr>


				<%
				for (User user : users) {
				%>
				<tr>
					<td align="center"><%=user.getName()%></td>
					<td><img alt="<%=user.getName()%>"
						src="<%=user.getImageLink()%>"
						style="height: 100px; width: 100px"></td>
					<td align="center"><%=user.getEmail()%></td>
					<td align="center"><%=user.getMobile()%></td>
					<td align="center"><%=user.getAge()%></td>
					<th>
						<a href="edit/<%=user.getId()%>"><button>Edit</button></a> 
						<a href="delete/<%=user.getId()%>"><button>Delete</button></a>
					</th>
				</tr>

				<%
				}
				%>

			</table>
		</div>
		<br> <br> <a href="add"><button>Add User</button></a>
	</div>
</body>
</html>
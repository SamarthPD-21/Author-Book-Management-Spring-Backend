<%@ taglib prefix="form" uri="http://www.springframework.org/tags/form" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>Add Author</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body>
<nav class="navbar navbar-expand-lg navbar-dark bg-dark">
    <div class="container">
        <a class="navbar-brand" href="/books">Library MVC</a>
        <div class="navbar-nav">
            <a class="nav-link" href="/books">Books</a>
            <a class="nav-link" href="/books/add">Add Book</a>
            <a class="nav-link" href="/authors">Authors</a>
            <a class="nav-link active" href="/authors/add">Add Author</a>
        </div>
    </div>
</nav>

<div class="container mt-4">
    <h2 class="mb-3">Add Author</h2>

    <form:form method="post" action="/authors/add" modelAttribute="author" class="card p-4">
        <div class="mb-3">
            <label for="name" class="form-label">Name</label>
            <form:input path="name" id="name" cssClass="form-control"/>
            <form:errors path="name" cssClass="text-danger"/>
        </div>
        <div class="d-flex gap-2">
            <button type="submit" class="btn btn-success">Save</button>
            <a href="/authors" class="btn btn-secondary">Cancel</a>
        </div>
    </form:form>
</div>
</body>
</html>

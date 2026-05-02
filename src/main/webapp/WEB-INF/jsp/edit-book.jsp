<%@ taglib prefix="form" uri="http://www.springframework.org/tags/form" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>Edit Book</title>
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
            <a class="nav-link" href="/authors/add">Add Author</a>
        </div>
    </div>
</nav>

<div class="container mt-4">
    <h2 class="mb-3">Edit Book</h2>

    <form:form method="post" action="/books/update/${book.id}" modelAttribute="book" class="card p-4">
        <div class="mb-3">
            <label for="title" class="form-label">Title</label>
            <form:input path="title" id="title" cssClass="form-control"/>
            <form:errors path="title" cssClass="text-danger"/>
        </div>

        <div class="mb-3">
            <label for="price" class="form-label">Price</label>
            <form:input path="price" id="price" type="number" step="0.01" cssClass="form-control"/>
            <form:errors path="price" cssClass="text-danger"/>
        </div>

        <div class="mb-3">
            <label for="author" class="form-label">Author</label>
            <form:select path="author.id" id="author" cssClass="form-select">
                <form:option value="" label="-- Select Author --"/>
                <form:options items="${authors}" itemValue="id" itemLabel="name"/>
            </form:select>
        </div>

        <div class="d-flex gap-2">
            <button type="submit" class="btn btn-primary">Update</button>
            <a href="/books" class="btn btn-secondary">Cancel</a>
        </div>
    </form:form>
</div>
</body>
</html>

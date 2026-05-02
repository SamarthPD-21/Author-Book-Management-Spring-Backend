<%@ taglib prefix="form" uri="http://www.springframework.org/tags/form" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>Edit Book</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="/css/library-ui.css">
</head>
<body class="app-shell">
<nav class="navbar navbar-expand-lg navbar-dark bg-dark library-navbar">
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

<main class="container page-layer py-4 py-lg-5">
    <section class="hero-banner mb-4">
        <span class="kicker">Update record</span>
        <h1 class="form-title display-6 mb-2 mt-2">Edit Book</h1>
        <p class="form-subtitle mb-0">Refine an existing book entry without leaving the streamlined interface.</p>
    </section>

    <section class="form-card fade-stagger">
        <form:form method="post" action="/books/update/${book.id}" modelAttribute="book">
            <div class="mb-4">
                <label for="title" class="form-label">Title</label>
                <form:input path="title" id="title" cssClass="form-control form-control-lg"/>
                <form:errors path="title" cssClass="text-danger"/>
            </div>

            <div class="mb-4">
                <label for="price" class="form-label">Price</label>
                <form:input path="price" id="price" type="number" step="0.01" cssClass="form-control form-control-lg"/>
                <form:errors path="price" cssClass="text-danger"/>
            </div>

            <div class="mb-4">
                <label for="author" class="form-label">Author</label>
                <form:select path="author.id" id="author" cssClass="form-select form-select-lg">
                    <form:option value="" label="-- Select Author --"/>
                    <form:options items="${authors}" itemValue="id" itemLabel="name"/>
                </form:select>
            </div>

            <div class="d-flex flex-wrap gap-2">
                <button type="submit" class="btn btn-primary btn-lg">Update Book</button>
                <a href="/books" class="btn btn-secondary btn-lg">Cancel</a>
            </div>
        </form:form>
    </section>
</main>
</body>
</html>

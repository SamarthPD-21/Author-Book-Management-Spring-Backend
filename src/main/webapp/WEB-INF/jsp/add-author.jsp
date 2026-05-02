<%@ taglib prefix="form" uri="http://www.springframework.org/tags/form" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>Add Author</title>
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
            <a class="nav-link active" href="/authors/add">Add Author</a>
        </div>
    </div>
</nav>

<main class="container page-layer py-4 py-lg-5">
    <section class="hero-banner mb-4">
        <span class="kicker">Create record</span>
        <h1 class="form-title display-6 mb-2 mt-2">Add Author</h1>
        <p class="form-subtitle mb-0">Introduce a new author into the catalog with a cleaner, more focused form.</p>
    </section>

    <section class="form-card fade-stagger">
        <form:form method="post" action="/authors/add" modelAttribute="author">
            <div class="mb-4">
                <label for="name" class="form-label">Name</label>
                <form:input path="name" id="name" cssClass="form-control form-control-lg" placeholder="Enter author name"/>
                <form:errors path="name" cssClass="text-danger"/>
            </div>
            <div class="d-flex flex-wrap gap-2">
                <button type="submit" class="btn btn-success btn-lg">Save Author</button>
                <a href="/authors" class="btn btn-secondary btn-lg">Cancel</a>
            </div>
        </form:form>
    </section>
</main>
</body>
</html>

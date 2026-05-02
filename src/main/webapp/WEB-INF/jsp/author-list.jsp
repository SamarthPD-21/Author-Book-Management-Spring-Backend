<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>Authors</title>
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
            <a class="nav-link active" href="/authors">Authors</a>
            <a class="nav-link" href="/authors/add">Add Author</a>
        </div>
    </div>
</nav>

<main class="container page-layer py-4 py-lg-5">
    <section class="hero-banner mb-4">
        <div class="d-flex flex-column flex-lg-row justify-content-between align-items-start align-items-lg-center gap-3">
            <div>
                <span class="kicker">Catalog overview</span>
                <h1 class="page-title display-6 mb-2 mt-2">Author List</h1>
                <p class="page-subtitle mb-0">Track every author in the library with a cleaner, more polished interface.</p>
            </div>
            <a class="btn btn-primary btn-lg" href="/authors/add">Add New Author</a>
        </div>
        <div class="d-flex flex-wrap gap-2 mt-3">
            <span class="stat-pill">${authors.size()} authors</span>
            <span class="stat-pill">Smooth hover states</span>
            <span class="stat-pill">Animated layout</span>
        </div>
    </section>

    <section class="content-card">
        <div class="table-shell">
            <table class="table library-table table-hover align-middle">
                <thead>
                <tr>
                    <th>ID</th>
                    <th>Name</th>
                </tr>
                </thead>
                <tbody>
                <c:forEach var="author" items="${authors}" varStatus="status">
                    <tr style="--row-index: ${status.index};">
                        <td>${author.id}</td>
                        <td>${author.name}</td>
                    </tr>
                </c:forEach>
                <c:if test="${empty authors}">
                    <tr>
                        <td colspan="2" class="empty-state text-center">No authors found.</td>
                    </tr>
                </c:if>
                </tbody>
            </table>
        </div>
    </section>
</main>
</body>
</html>

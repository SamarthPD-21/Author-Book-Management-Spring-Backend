<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>Books</title>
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
        <div class="d-flex flex-column flex-lg-row justify-content-between align-items-start align-items-lg-center gap-3">
            <div>
                <span class="kicker">Library catalog</span>
                <h1 class="page-title display-6 mb-2 mt-2">Book List</h1>
                <p class="page-subtitle mb-0">Search, manage, and edit books with a calmer layout and richer visual depth.</p>
            </div>
            <a class="btn btn-primary btn-lg" href="/books/add">Add New Book</a>
        </div>
        <div class="d-flex flex-wrap gap-2 mt-3">
            <span class="stat-pill">${books.size()} books</span>
            <span class="stat-pill">Animated rows</span>
            <span class="stat-pill">Quick search</span>
        </div>
    </section>

    <section class="search-panel fade-stagger">
        <form class="row g-2 align-items-center" method="get" action="/books">
            <div class="col-12 col-lg-8">
                <input type="text" class="form-control form-control-lg" name="authorName" value="${authorName}" placeholder="Filter by author name">
            </div>
            <div class="col-6 col-lg-2">
                <button type="submit" class="btn btn-outline-secondary w-100 btn-lg">Search</button>
            </div>
            <div class="col-6 col-lg-2">
                <a href="/books" class="btn btn-outline-dark w-100 btn-lg">Reset</a>
            </div>
        </form>
    </section>

    <section class="content-card">
        <div class="table-shell">
            <table class="table library-table table-hover align-middle">
                <thead>
                <tr>
                    <th>ID</th>
                    <th>Title</th>
                    <th>Price</th>
                    <th>Author</th>
                    <th>Actions</th>
                </tr>
                </thead>
                <tbody>
                <c:forEach var="book" items="${books}" varStatus="status">
                    <tr style="--row-index: ${status.index};">
                        <td>${book.id}</td>
                        <td>${book.title}</td>
                        <td>${book.price}</td>
                        <td>${book.author.name}</td>
                        <td>
                            <div class="d-flex flex-wrap gap-2">
                                <a href="/books/edit/${book.id}" class="btn btn-sm btn-warning">Edit</a>
                                <a href="/books/delete/${book.id}" class="btn btn-danger btn-sm">Delete</a>
                            </div>
                        </td>
                    </tr>
                </c:forEach>
                <c:if test="${empty books}">
                    <tr>
                        <td colspan="5" class="empty-state text-center">No books found.</td>
                    </tr>
                </c:if>
                </tbody>
            </table>
        </div>
    </section>
</main>
</body>
</html>

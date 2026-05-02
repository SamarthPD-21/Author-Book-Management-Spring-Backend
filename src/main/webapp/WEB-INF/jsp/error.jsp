<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>Error</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="/css/library-ui.css">
</head>
<body class="app-shell">
<nav class="navbar navbar-expand-lg navbar-dark bg-dark library-navbar">
    <div class="container">
        <a class="navbar-brand" href="/books">Library MVC</a>
    </div>
</nav>

<main class="container page-layer py-4 py-lg-5">
    <section class="error-panel">
        <span class="kicker" style="background: rgba(255, 107, 107, 0.14); color: #ffb3b3;">Something went wrong</span>
        <h1 class="error-title display-6 mt-3 mb-2">Request failed</h1>
        <p class="mb-4">${errorMessage}</p>
        <a href="/books" class="btn btn-dark btn-lg">Back to Books</a>
    </section>
</main>
</body>
</html>

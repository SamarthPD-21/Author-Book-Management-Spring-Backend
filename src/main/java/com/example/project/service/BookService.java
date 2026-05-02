package com.example.project.service;

import com.example.project.entity.Author;
import com.example.project.entity.Book;
import com.example.project.repository.AuthorRepository;
import com.example.project.repository.BookRepository;
import java.util.List;
import org.springframework.stereotype.Service;

@Service
public class BookService {

    private final BookRepository bookRepository;
    private final AuthorRepository authorRepository;

    public BookService(BookRepository bookRepository, AuthorRepository authorRepository) {
        this.bookRepository = bookRepository;
        this.authorRepository = authorRepository;
    }

    public Book createBook(Book book) {
        Author author = resolveAuthor(book);
        book.setAuthor(author);
        return bookRepository.save(book);
    }

    public List<Book> getAllBooks() {
        return bookRepository.findAll();
    }

    public Book getBookById(Long id) {
        return bookRepository.findById(id)
                .orElseThrow(() -> new RuntimeException("Book not found with id: " + id));
    }

    public Book updateBook(Long id, Book updatedBook) {
        Book existingBook = getBookById(id);
        Author author = resolveAuthor(updatedBook);

        existingBook.setTitle(updatedBook.getTitle());
        existingBook.setPrice(updatedBook.getPrice());
        existingBook.setAuthor(author);

        return bookRepository.save(existingBook);
    }

    public List<Book> getBooksByAuthorName(String name) {
        return bookRepository.findBooksByAuthorName(name);
    }

    private Author resolveAuthor(Book book) {
        if (book.getAuthor() == null || book.getAuthor().getId() == null) {
            throw new RuntimeException("Author is required for a book");
        }
        return authorRepository.findById(book.getAuthor().getId())
                .orElseThrow(() -> new RuntimeException("Author not found with id: " + book.getAuthor().getId()));
    }

    public void deleteBook(Long id) {
        if (!bookRepository.existsById(id)) {
            throw new RuntimeException("Book not found");
        }
        bookRepository.deleteById(id);
    }   
}

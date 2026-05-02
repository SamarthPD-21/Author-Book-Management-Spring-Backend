package com.example.project.service;

import static org.assertj.core.api.Assertions.assertThat;
import static org.assertj.core.api.Assertions.assertThatThrownBy;

import com.example.project.entity.Author;
import com.example.project.entity.Book;
import com.example.project.repository.AuthorRepository;
import com.example.project.repository.BookRepository;
import org.junit.jupiter.api.Test;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.boot.test.context.SpringBootTest;

@SpringBootTest
class BookServiceTest {

    @Autowired
    private BookService bookService;

    @Autowired
    private AuthorRepository authorRepository;

    @Autowired
    private BookRepository bookRepository;

    @Test
    void shouldCreateBook() {
        Author author = authorRepository.save(Author.builder().name("Create Author").build());
        Book book = Book.builder()
                .title("Create Book")
                .price(50.0)
                .author(Author.builder().id(author.getId()).build())
                .build();

        Book savedBook = bookService.createBook(book);

        assertThat(savedBook.getId()).isNotNull();
        assertThat(savedBook.getAuthor().getId()).isEqualTo(author.getId());
    }

    @Test
    void shouldUpdateBook() {
        Author firstAuthor = authorRepository.save(Author.builder().name("First Author").build());
        Author secondAuthor = authorRepository.save(Author.builder().name("Second Author").build());
        Book savedBook = bookRepository.save(
                Book.builder().title("Old Title").price(15.0).author(firstAuthor).build());

        Book updatedBook = Book.builder()
                .title("Updated Title")
                .price(25.0)
                .author(Author.builder().id(secondAuthor.getId()).build())
                .build();

        Book result = bookService.updateBook(savedBook.getId(), updatedBook);

        assertThat(result.getTitle()).isEqualTo("Updated Title");
        assertThat(result.getPrice()).isEqualTo(25.0);
        assertThat(result.getAuthor().getId()).isEqualTo(secondAuthor.getId());
    }

    @Test
    void shouldThrowExceptionWhenUpdatingMissingBook() {
        Author author = authorRepository.save(Author.builder().name("Missing Author").build());
        Book updatedBook = Book.builder()
                .title("No Book")
                .price(12.0)
                .author(Author.builder().id(author.getId()).build())
                .build();

        assertThatThrownBy(() -> bookService.updateBook(99999L, updatedBook))
                .isInstanceOf(RuntimeException.class)
                .hasMessageContaining("Book not found");
    }
}

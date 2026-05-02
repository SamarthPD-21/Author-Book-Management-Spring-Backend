package com.example.project.repository;

import static org.assertj.core.api.Assertions.assertThat;

import com.example.project.entity.Author;
import com.example.project.entity.Book;
import java.util.List;
import org.junit.jupiter.api.Test;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.boot.test.autoconfigure.orm.jpa.DataJpaTest;

@DataJpaTest
class BookRepositoryTest {

    @Autowired
    private BookRepository bookRepository;

    @Autowired
    private AuthorRepository authorRepository;

    @Test
    void shouldSaveBook() {
        Author author = authorRepository.save(Author.builder().name("Author One").build());
        Book book = Book.builder().title("Spring in Action").price(40.0).author(author).build();

        Book savedBook = bookRepository.save(book);

        assertThat(savedBook.getId()).isNotNull();
        assertThat(savedBook.getTitle()).isEqualTo("Spring in Action");
    }

    @Test
    void shouldFindBooksByAuthorNameUsingJoinQuery() {
        Author targetAuthor = authorRepository.save(Author.builder().name("Kartik").build());
        Author otherAuthor = authorRepository.save(Author.builder().name("Other").build());

        bookRepository.save(Book.builder().title("Book A").price(10.0).author(targetAuthor).build());
        bookRepository.save(Book.builder().title("Book B").price(20.0).author(targetAuthor).build());
        bookRepository.save(Book.builder().title("Book C").price(30.0).author(otherAuthor).build());

        List<Book> result = bookRepository.findBooksByAuthorName("Kartik");

        assertThat(result).hasSize(2);
        assertThat(result).extracting(Book::getTitle).containsExactlyInAnyOrder("Book A", "Book B");
    }
}

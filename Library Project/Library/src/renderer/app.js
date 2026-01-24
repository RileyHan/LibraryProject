import { searchBooks } from "./api.js";
import { renderSearchResults } from "./ui.js";

document.addEventListener("DOMContentLoaded", async () => {
  // "All Books" Page
  const allBooksList = document.getElementById("all-books-list");
  const titleSearch = document.getElementById("titleSearch");
  const authorSearch = document.getElementById("authorSearch");
  const isbnSearch = document.getElementById("isbnSearch");

  // "My Library" Page
  const myLibraryList = document.getElementById("my-library-list");

  // Fetch and Display Default Books for All Books Page
  const fetchDefaultBooks = async () => {
    const defaultBooks = await searchBooks("fiction"); // Example: Load "fiction" books by default
    renderSearchResults(defaultBooks, allBooksList);
  };

  // Add Event Listeners for Searches (All Books)
  if (titleSearch) {
    titleSearch.addEventListener("input", async () => {
      const query = titleSearch.value.trim();
      if (query) {
        const books = await searchBooks(`title:${query}`);
        renderSearchResults(books, allBooksList);
      }
    });
  }
  if (authorSearch) {
    authorSearch.addEventListener("input", async () => {
      const query = authorSearch.value.trim();
      if (query) {
        const books = await searchBooks(`author:${query}`);
        renderSearchResults(books, allBooksList);
      }
    });
  }
  if (isbnSearch) {
    isbnSearch.addEventListener("input", async () => {
      const query = isbnSearch.value.trim();
      if (query) {
        const books = await searchBooks(`isbn:${query}`);
        renderSearchResults(books, allBooksList);
      }
    });
  }

  // Initialize Default Data on "All Books" Page
  if (allBooksList) {
    await fetchDefaultBooks();
  }

  // Static Test for My Library Page (You can replace this with API call)
  const libraryTestData = [
    { title: "My Book 1", authors: ["Author A"], firstPublishYear: 2022 },
    { title: "My Book 2", authors: ["Author B"], firstPublishYear: 2018 },
  ];
  if (myLibraryList) {
    renderSearchResults(libraryTestData, myLibraryList); // Render test data
  }
});
import { searchBooks } from "./api.js";
import { renderSearchResults } from "./ui.js";

document.addEventListener("DOMContentLoaded", async () => {
  console.log("All Books script loaded and initialized."); // Ensure the script is running

  // "All Books" Page DOM Elements
  const allBooksList = document.getElementById("all-books-list"); // Your <tbody> element
  const titleSearch = document.getElementById("titleSearch");
  const authorSearch = document.getElementById("authorSearch");
  const isbnSearch = document.getElementById("isbnSearch");

  // Validate if required DOM elements are available
  if (!allBooksList) {
    console.error("Error: <tbody id='all-books-list'> not found in the DOM.");
    return;
  }
  if (!titleSearch || !authorSearch || !isbnSearch) {
    console.error("Error: One or more search input fields are missing.");
    return;
  }

  /**
   * Fetch and display default books in the table
   */
  const fetchDefaultBooks = async () => {
    try {
      console.log("Fetching default books...");
      const defaultBooks = await searchBooks("fiction"); // Default query is "fiction"
      console.log("Fetched default books: ", defaultBooks);
      renderSearchResults(defaultBooks, allBooksList);
    } catch (error) {
      console.error("Error fetching default books:", error);
    }
  };

  /**
   * Handle dynamic searches based on input and type
   * @param {HTMLElement} searchInput - Input field element
   * @param {string} type - The type of search (title, author, or isbn)
   */
  const handleSearch = async (searchInput, type) => {
    const query = searchInput.value.trim();
    if (query) {
      console.log(`Searching by ${type} with query: ${query}`);
      try {
        const books = await searchBooks(`${type}:${query}`);
        console.log(`Books retrieved for ${type} search:`, books);
        renderSearchResults(books, allBooksList);
      } catch (error) {
        console.error(`Error searching for ${type}:`, error);
      }
    } else {
      console.log("Search input is empty. Loading default books...");
      await fetchDefaultBooks();
    }
  };

  // Attach event listeners for searches
  if (titleSearch) {
    titleSearch.addEventListener("input", async () => {
      await handleSearch(titleSearch, "title");
    });
  }
  if (authorSearch) {
    authorSearch.addEventListener("input", async () => {
      await handleSearch(authorSearch, "author");
    });
  }
  if (isbnSearch) {
    isbnSearch.addEventListener("input", async () => {
      await handleSearch(isbnSearch, "isbn");
    });
  }

  // Fetch default books when the page loads
  console.log("Initialized: Fetching default books...");
  await fetchDefaultBooks();
});
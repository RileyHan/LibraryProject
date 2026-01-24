/**
 * Render a list of books into the provided container.
 * @param {Array} books - The list of books to display.
 * @param {HTMLElement} container - The DOM container where books will be displayed.
 */
export function renderSearchResults(books, container) {
  container.innerHTML = ""; // Clear existing content

  if (!books.length) {
    container.innerHTML = "<p>No books found.</p>";
    return;
  }

  books.forEach((book) => {
    const listItem = document.createElement("li");
    listItem.classList.add("book-item");
    listItem.innerHTML = `
      <strong>${book.title}</strong><br>
      <em>by ${book.authors.join(", ")}</em><br>
      <span>First Published: ${book.firstPublishYear}</span>
    `;
    container.appendChild(listItem);
  });
}
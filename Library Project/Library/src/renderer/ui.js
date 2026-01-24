/**
 * Render a list of books into the table body (`<tbody>`).
 * @param {Array} books - The list of books to display.
 * @param {HTMLElement} container - The `<tbody>` DOM element where rows will be appended.
 */
export function renderSearchResults(books, container) {
  if (!container) {
    console.error("Error: Container <tbody> element not found in the DOM.");
    return;
  }

  console.log("Books received for rendering: ", books); // Debug log
  container.innerHTML = ""; // Clear the table body

  // Check if no books are available
  if (!books.length) {
    console.log("No books to display. Showing a 'No books found' message.");
    const noResultsRow = document.createElement("tr");
    noResultsRow.innerHTML = `
      <td colspan="5" style="text-align:center; color:gray;">No books found.</td>
    `;
    container.appendChild(noResultsRow);
    return;
  }

  // Render each book as a new table row
  books.forEach((book, index) => {
    const row = document.createElement("tr");
    row.innerHTML = `
      <td>${book.title || "N/A"}</td>
      <td>${book.authors ? book.authors.join(", ") : "N/A"}</td>
      <td>${book.firstPublishYear || "N/A"}</td>
      <td>${book.publisher || "N/A"}</td>
      <td>${book.isbn || "N/A"}</td>
    `;

    // Optional: Add a row ID for debugging
    row.setAttribute("data-row-index", index);

    container.appendChild(row); // Append the row to the table body
  });

  console.log(`Rendering complete. Total rows rendered: ${books.length}`);
}
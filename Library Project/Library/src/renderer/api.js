const BASE_URL = "https://openlibrary.org";

/**
 * Fetch books from Open Library API.
 * @param {string} query - The search query (e.g., keywords, author, title).
 * @returns {Promise<Array<Object>>} A list of books sorted alphabetically by title.
 */
export async function searchBooks(query) {
  const url = `${BASE_URL}/search.json?q=${encodeURIComponent(query)}`;
  console.log("API Request URL:", url); // Log the API endpoint for debugging

  try {
    const response = await fetch(url);

    // Validate the response
    if (!response.ok) {
      throw new Error(`HTTP Error! Status: ${response.status}`);
    }

    const data = await response.json();
    console.log("Raw API Response:", data.docs); // Log raw API response for debugging

    // Process the API data and return a cleaned list of books
    const books = data.docs
      .map((doc) => ({
        title: doc.title || "Unknown Title",
        authors: doc.author_name || ["Unknown Author"],
        firstPublishYear: doc.first_publish_year || "Unknown Year",
        publisher: doc.publisher ? doc.publisher[0] : "Unknown Publisher",
        isbn: doc.isbn ? doc.isbn[0] : "N/A",
        numberOfPages: doc.number_of_pages_median || "N/A",
        language: doc.language ? doc.language[0] : "Unknown",
      }))
      .sort((a, b) => a.title.localeCompare(b.title)); // Sort the books alphabetically by title

    console.log("Processed Books:", books); // Log processed data

    return books;
  } catch (error) {
    // Log and return an empty array on error
    console.error("SearchBooks Error:", error.message);
    return [];
  }
}
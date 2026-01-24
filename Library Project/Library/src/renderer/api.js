const BASE_URL = "https://openlibrary.org";

/**
 * Search for books in Open Library.
 * @param {string} query - The search query (e.g., title, author, general keywords).
 * @returns {Promise<Array>} - List of books matching the query.
 */
export async function searchBooks(query) {
  const url = `${BASE_URL}/search.json?q=${encodeURIComponent(query)}`;
  try {
    const response = await fetch(url);
    const data = await response.json();
    return data.docs.map((doc) => ({
      title: doc.title || "Unknown Title",
      authors: doc.author_name || ["Unknown Author"],
      firstPublishYear: doc.first_publish_year || "N/A",
    }));
  } catch (error) {
    console.error("Search API Error:", error);
    return [];
  }
}
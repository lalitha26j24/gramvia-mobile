import { expandQueryTerms } from './searchSynonyms';

/**
 * Lightweight Levenshtein distance for typo tolerance (e.g. "penson" -> "pension").
 */
export function levenshtein(a: string, b: string): number {
  if (a === b) return 0;
  if (!a.length) return b.length;
  if (!b.length) return a.length;

  const matrix: number[][] = Array.from({ length: a.length + 1 }, () =>
    new Array(b.length + 1).fill(0)
  );
  for (let i = 0; i <= a.length; i++) matrix[i][0] = i;
  for (let j = 0; j <= b.length; j++) matrix[0][j] = j;

  for (let i = 1; i <= a.length; i++) {
    for (let j = 1; j <= b.length; j++) {
      const cost = a[i - 1] === b[j - 1] ? 0 : 1;
      matrix[i][j] = Math.min(
        matrix[i - 1][j] + 1,
        matrix[i][j - 1] + 1,
        matrix[i - 1][j - 1] + cost
      );
    }
  }
  return matrix[a.length][b.length];
}

export function matchesSmartSearch(query: string, searchableText: string): boolean {
  const cleanQuery = query.trim().toLowerCase();
  if (!cleanQuery) return true;

  const haystack = searchableText.toLowerCase();
  const expandedTerms = expandQueryTerms(cleanQuery);

  // 1. Direct or synonym substring match
  if (expandedTerms.some((term) => haystack.includes(term))) {
    return true;
  }

  // 2. Typo-tolerant word match for English/transliterated tokens
  const words = haystack.split(/[^a-z0-9\u0B80-\u0BFF\u0900-\u097F]+/).filter(Boolean);
  const maxDist = cleanQuery.length >= 6 ? 2 : 1;
  return words.some((word) => {
    if (Math.abs(word.length - cleanQuery.length) > maxDist) return false;
    return levenshtein(cleanQuery, word) <= maxDist;
  });
}

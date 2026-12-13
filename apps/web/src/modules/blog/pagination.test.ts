import { describe, expect, it } from "vitest";
import { getPaginationMeta, normalizePage, paginate } from "./pagination";

describe("paginate", () => {
  const items = ["a", "b", "c", "d", "e"];

  it("returns sliced items and metadata for a valid page", () => {
    const result = paginate(items, { page: 2, pageSize: 2 });

    expect(result.items).toEqual(["c", "d"]);
    expect(result.pagination).toEqual({
      page: 2,
      pageSize: 2,
      totalItems: 5,
      totalPages: 3,
      hasNextPage: true,
      hasPreviousPage: true,
    });
  });

  it("handles empty list", () => {
    const result = paginate([], { page: 1, pageSize: 5 });

    expect(result.items).toEqual([]);
    expect(result.pagination.totalPages).toBe(0);
    expect(result.pagination.hasNextPage).toBe(false);
    expect(result.pagination.hasPreviousPage).toBe(false);
  });
});

describe("getPaginationMeta", () => {
  it("computes pagination metadata for first page", () => {
    expect(getPaginationMeta(10, { page: 1, pageSize: 4 })).toEqual({
      page: 1,
      pageSize: 4,
      totalItems: 10,
      totalPages: 3,
      hasNextPage: true,
      hasPreviousPage: false,
    });
  });
});

describe("normalizePage", () => {
  it("clamps numeric and string pages between 1 and maxPage", () => {
    expect(normalizePage("2", 5)).toBe(2);
    expect(normalizePage("99", 5)).toBe(5);
    expect(normalizePage("0", 5)).toBe(1);
    expect(normalizePage("abc", 5)).toBe(1);
    expect(normalizePage(-3, 5)).toBe(1);
    expect(normalizePage(10, 5)).toBe(5);
    expect(normalizePage(undefined, 5)).toBe(1);
  });
});

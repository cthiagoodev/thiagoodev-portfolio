import { afterEach, beforeEach, describe, expect, it, vi } from "vitest";
import { formatDate } from "./format-date";

describe("formatDate", () => {
  beforeEach(() => {
    vi.useFakeTimers();
    vi.setSystemTime(new Date("2026-06-15T12:00:00Z"));
  });

  afterEach(() => {
    vi.useRealTimers();
  });

  it("returns Today when date is today", () => {
    expect(formatDate("2026-06-15T10:00:00Z")).toBe("Today");
  });

  it("formats dates within the last 7 days", () => {
    expect(formatDate("2026-06-12")).toBe("June 12, 2026 (3d ago)");
  });

  it("formats dates within the last 30 days in weeks", () => {
    expect(formatDate("2026-06-01")).toBe("June 1, 2026 (2w ago)");
  });

  it("formats dates within the last year in months", () => {
    expect(formatDate("2026-03-15")).toBe("March 15, 2026 (3mo ago)");
  });

  it("formats dates older than a year in years", () => {
    expect(formatDate("2024-06-15")).toBe("June 15, 2024 (2y ago)");
  });
});

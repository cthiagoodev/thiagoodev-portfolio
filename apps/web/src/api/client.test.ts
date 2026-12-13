import { afterEach, beforeEach, describe, expect, it, vi } from "vitest";
import { fetchApi } from "./client";

const mockGetApiUrl = vi.fn<() => string | undefined>();

vi.mock("@/config/env", () => ({
  getApiUrl: () => mockGetApiUrl(),
}));

describe("fetchApi", () => {
  beforeEach(() => {
    vi.stubGlobal("fetch", vi.fn());
    vi.spyOn(console, "warn").mockImplementation(() => {});
    vi.spyOn(console, "error").mockImplementation(() => {});
  });

  afterEach(() => {
    vi.restoreAllMocks();
    vi.unstubAllGlobals();
  });

  it("returns parsed JSON when API responds with 200 OK", async () => {
    mockGetApiUrl.mockReturnValue("http://api:8080/api");
    vi.mocked(fetch).mockResolvedValue({
      ok: true,
      json: async () => ({ name: "Thiago" }),
    } as Response);

    const result = await fetchApi<{ name: string }>("/about");

    expect(result).toEqual({ name: "Thiago" });
    expect(fetch).toHaveBeenCalledWith("http://api:8080/api/about", {
      headers: { Accept: "application/json" },
    });
  });

  it("returns null and warns when API_URL is not configured", async () => {
    mockGetApiUrl.mockReturnValue(undefined);

    const result = await fetchApi("/about");

    expect(result).toBeNull();
    expect(fetch).not.toHaveBeenCalled();
  });

  it("returns null when API responds with HTTP error and JSON detail", async () => {
    mockGetApiUrl.mockReturnValue("http://api:8080/api");
    vi.mocked(fetch).mockResolvedValue({
      ok: false,
      status: 404,
      json: async () => ({ error: "Not Found" }),
    } as Response);

    const result = await fetchApi("/projects");

    expect(result).toBeNull();
  });

  it("returns null when API responds with HTTP 500 and invalid JSON", async () => {
    mockGetApiUrl.mockReturnValue("http://api:8080/api");
    vi.mocked(fetch).mockResolvedValue({
      ok: false,
      status: 500,
      json: async () => {
        throw new Error("invalid json");
      },
    } as unknown as Response);

    const result = await fetchApi("/projects");

    expect(result).toBeNull();
  });

  it("returns null when fetch throws a network error", async () => {
    mockGetApiUrl.mockReturnValue("http://api:8080/api");
    vi.mocked(fetch).mockRejectedValue(new Error("ECONNREFUSED"));

    const result = await fetchApi("/skills");

    expect(result).toBeNull();
  });
});

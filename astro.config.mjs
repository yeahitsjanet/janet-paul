import { defineConfig } from "astro/config";

export default defineConfig({
  site: "https://janetpaul.com",
  // Hide Astro's floating dev toolbar so the local preview looks like the real site.
  devToolbar: { enabled: false },
  build: {
    // The CSS is small, so inline it: one less request before first paint.
    inlineStylesheets: "always",
  },
});

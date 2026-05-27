import { cloudflare } from "@cloudflare/vite-plugin";
import tailwindcss from "@tailwindcss/vite";
import { tanstackStart } from "@tanstack/react-start/plugin/vite";
import react from "@vitejs/plugin-react";
import { defineConfig } from "vite";
import tsConfigPaths from "vite-tsconfig-paths";

export default defineConfig(({ command }) => ({
  plugins: [
    tsConfigPaths(),
    tailwindcss(),
    // Order matters: Cloudflare plugin first
    command === "build" ? cloudflare({ viteEnvironment: { name: "ssr" } }) : null,
    tanstackStart({
      server: { entry: "server" },
      // Enable better code splitting
      autoCodeSplitting: true,
    }),
    react(),
  ].filter(Boolean),

  resolve: {
    dedupe: ["@tanstack/react-router", "react", "react-dom"],
  },

  // Important for Cloudflare + TanStack
  ssr: {
    noExternal: [
      "@tanstack/start-client-core",
      "@tanstack/start-server-core",
      "@tanstack/react-router",
    ],
  },

  build: {
    rollupOptions: {
      output: {
        manualChunks: {
          vendor: ["react", "react-dom"],
          router: ["@tanstack/react-router"],
        },
      },
    },
  },
}));
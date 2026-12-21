// @ts-check
import { defineConfig } from "astro/config";

export default defineConfig({
    vite: {
        server: {
            fs: {
                allow: [".", "../shared"],
            },
        },
    },

    i18n: {
        locales: [
            "en",
            "ru",
            "tr",
            "it",
            "ko",
            "es",
            "pt",
            "fr",
            "vi",
            "sv",
            "de",
            "hu",
            "zh-CN",
            "sl",
            "cs",
            "ja",
        ],
        defaultLocale: "en",
    },
    publicDir: "../shared/public",
});

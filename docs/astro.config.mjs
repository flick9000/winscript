// @ts-check
import { defineConfig } from "astro/config";
import starlight from "@astrojs/starlight";

export default defineConfig({
    site: "https://docs.winscript.cc",
    publicDir: "../shared/public",
    integrations: [
        starlight({
            title: "WinScript",
            description:
                "WinScript is a lightweight and easy to use tool designed to improve and customize your Windows experience. Easily remove bloatware, disable telemetry, improve Windows performance, bulk install your favorite apps, and more.",
            logo: {
                src: "./src/assets/logo.png",
            },
            favicon: "/favicon.ico",
            customCss: ["./src/assets/theme.css", "@fontsource-variable/inter"],
            social: [
                { icon: "github", label: "GitHub", href: "https://github.com/flick9000/winscript" },
                { icon: "seti:coffee", label: "Ko-fi", href: "https://ko-fi.com/flick9000" },
            ],
            sidebar: [
                {
                    label: "User Guides",
                    items: [
                        { slug: "" },
                        { slug: "user/gettingstarted" },
                        { slug: "user/tweaks" },
                        { slug: "user/applications" },
                        { slug: "user/autounattend" },
                    ],
                },
                {
                    label: "Dev Guides",
                    items: [{ autogenerate: { directory: "architecture" } }],
                },
                {
                    label: "Help",
                    items: [{ autogenerate: { directory: "help" } }],
                },
            ],
        }),
    ],
});

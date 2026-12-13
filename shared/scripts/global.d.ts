declare global {
    interface Window {
        manualURLs?: string[];
        hljs?: typeof import("highlight.js");
    }
}

export {};

declare global {
    interface Window {
        manualURLs?: string[];
        hljs?: typeof import("highlight.js");
        notify: (title: string, desc: string) => void;
        t: Record<string, string>;
    }
}

export {};

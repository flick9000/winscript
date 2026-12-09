document.addEventListener("DOMContentLoaded", function () {
    function addScript(content: string, className = "script", container: HTMLElement | null) {
        if (!container) return;

        const wrapper = document.createElement("div");
        wrapper.className = className;

        const code = document.createElement("code");
        code.className = "language-powershell";
        code.textContent = content;

        wrapper.appendChild(code);
        container.appendChild(wrapper);
        window.hljs?.highlightElement(code);
    }

    function removeScripts(className: string, container: HTMLElement) {
        container?.querySelectorAll(`.${className}`).forEach((el) => el.remove());
    }

    const helpers = import.meta.glob("../helpers/*.ps1", {
        eager: true,
        query: "?raw",
        import: "default",
    }) as Record<string, string>;

    const helpersContainer = document.getElementById("helperFunctions") as HTMLElement;
    for (const [path, content] of Object.entries(helpers)) {
        addScript(content, "helper-function", helpersContainer);
    }

    const tweaks = import.meta.glob("../tweaks/*.ps1", {
        eager: true,
        query: "?raw",
        import: "default",
    }) as Record<string, string>;

    const checkboxItems = Object.keys(tweaks).map(
        (tweak) =>
            tweak
                .split(/[/\\]/)
                .pop()
                ?.replace(/\.ps1$/i, "") ?? "",
    );

    const scriptsContainer = document.querySelector(".allScripts") as HTMLElement;
    checkboxItems.forEach((id) => {
        const checkbox = document.getElementById(id);
        if (!checkbox) return;

        checkbox.addEventListener("change", () => {
            removeScripts(id, scriptsContainer);
            if (checkbox instanceof HTMLInputElement && checkbox.checked) {
                let content = tweaks[`../tweaks/${id}.ps1`];
                addScript(content, id, scriptsContainer);
            }
        });
    });

    const radios = document.querySelectorAll('input[type="radio"]');
    radios.forEach((radio) => {
        radio.addEventListener("change", () => {
            if (radio instanceof HTMLInputElement && radio.checked) {
                const groupName = radio.name;

                document
                    .querySelectorAll(`input[type="radio"][name="${groupName}"]`)
                    .forEach((otherRadio) => {
                        if (otherRadio !== radio) removeScripts(otherRadio.id, scriptsContainer);
                    });
            }
        });
    });
});

// Uncheck all
function uncheckAll() {
    const checkboxes = document.querySelectorAll('input[type="checkbox"]');
    const radios = document.querySelectorAll('input[type="radio"]');
    const indicator = document.querySelectorAll(".indicator");

    window.manualURLs = [];

    const manualList = document.getElementById("manualList");
    if (manualList) manualList.innerHTML = "";

    checkboxes.forEach((checkbox) => {
        if (checkbox instanceof HTMLInputElement && checkbox.checked) {
            checkbox.checked = false;
            checkbox.dispatchEvent(new Event("change"));
        }
    });

    radios.forEach((radio) => {
        if (radio instanceof HTMLInputElement && radio.checked) {
            radio.checked = false;
            radio.dispatchEvent(new Event("change"));
        }
    });

    indicator.forEach((indicator) => {
        indicator.textContent = indicator.getAttribute("data-off") || "Off";
    });

    const chocolateyContainer = document.querySelector(".chocolatey-container");
    const wingetContainer = document.querySelector(".winget-container");
    const installDiv = document.querySelector(".div-install");

    if (chocolateyContainer instanceof HTMLDivElement) chocolateyContainer.style.display = "none";
    if (wingetContainer instanceof HTMLDivElement) wingetContainer.style.display = "none";
    if (installDiv instanceof HTMLDivElement) installDiv.style.display = "none";
}

document.getElementById("uncheckAll")?.addEventListener("click", uncheckAll);

// Presets
const presets: Record<string, string[]> = {
    basic: [
        "cleanmgr",
        "cleantemp",
        "sfc",
        "recall",
        "debloatedge",
        "taskbarwidgets",
        "wpbt",
        "diagaccess",
        "aigenerationaccess",
        "updatepause",
        "activityfeed",
        "wtelemetry",
        "wsearchtelemetry",
        "appexperience",
        "targetads",
        "nvidiatelemetry",
        "deliveryoptimization",
        "manualservices",
        "mousedelay",
        "endtask",
    ],
    strict: [
        "cleanmgr",
        "cleantemp",
        "sfc",
        "recall",
        "msstoreupdates",
        "debloatedge",
        "copilot",
        "notepadrewrite",
        "clicktodo",
        "paintai",
        "aiappxpackages",
        "aifiles",
        "taskbarwidgets",
        "accinfoaccess",
        "contactsaccess",
        "callhistoryaccess",
        "messagingaccess",
        "emailaccess",
        "tasksaccess",
        "diagaccess",
        "phoneaccess",
        "trustedaccess",
        "calendaraccess",
        "motionaccess",
        "radioaccess",
        "recordingsaccess",
        "screenshotborderaccess",
        "aigenerationaccess",
        "updatepause",
        "wpbt",
        "bitlocker",
        "cloudsync",
        "activityfeed",
        "automap",
        "wtelemetry",
        "wsearchtelemetry",
        "officetelemetry",
        "appexperience",
        "wfeedback",
        "handwriting",
        "windowsdrm",
        "cloudbasedspeech",
        "targetads",
        "nvidiatelemetry",
        "powershelltelemetry",
        "deliveryoptimization",
        "ultimateperformance",
        "manualservices",
        "hags",
        "ipv6",
        "mousedelay",
        "limitdefender",
        "disableprefetch",
        "faststartup",
        "endtask",
        "filextensions",
        "hiddenfiles",
    ],
    extreme: [
        "cleanmgr",
        "cleantemp",
        "dism",
        "sfc",
        "resetnetwork",
        "thirdparty",
        "msapps",
        "xbox",
        "microsoftstore",
        "msstoreupdates",
        "onedrive",
        "debloatedge",
        "group-windowsai",
        "taskbarwidgets",
        "locationaccess",
        "accinfoaccess",
        "contactsaccess",
        "callhistoryaccess",
        "messagingaccess",
        "emailaccess",
        "tasksaccess",
        "diagaccess",
        "voiceactivationaccess",
        "phoneaccess",
        "trustedaccess",
        "calendaraccess",
        "motionaccess",
        "radioaccess",
        "recordingsaccess",
        "screenshotborderaccess",
        "aigenerationaccess",
        "updatepause",
        "wpbt",
        "bitlocker",
        "cloudsync",
        "activityfeed",
        "notificationtray",
        "automap",
        "default0user",
        "group-windowstelemetry",
        "group-3rdpartytelemetry",
        "deliveryoptimization",
        "gamebar",
        "ultimateperformance",
        "manualservices",
        "hags",
        "ipv6",
        "mousedelay",
        "limitdefender",
        "coreisolation",
        "disableprefetch",
        "storagesense",
        "wsearch",
        "faststartup",
        "endtask",
        "homegallery",
        "filextensions",
        "hiddenfiles",
        "stickykeys",
    ],
};

const applyPreset = (ids: string[]) => {
    uncheckAll();
    ids.forEach((id) => {
        const checkbox = document.getElementById(id);
        if (checkbox instanceof HTMLInputElement) {
            checkbox.checked = true;
            checkbox.dispatchEvent(new Event("change"));
        }
    });
};

["basic", "strict", "extreme"].forEach((preset) =>
    document
        .getElementById(`${preset}Preset`)
        ?.addEventListener("click", () => applyPreset(presets[preset])),
);

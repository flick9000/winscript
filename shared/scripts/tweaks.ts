document.addEventListener("DOMContentLoaded", function () {
    const parentDiv = document.querySelector(".allScripts");

    function addScript(className: string, scriptContent: string) {
        const newDiv = document.createElement("div");
        const codeElement = document.createElement("code");

        newDiv.className = className;
        codeElement.className = "language-powershell";
        codeElement.textContent = scriptContent;

        newDiv.appendChild(codeElement);
        parentDiv?.appendChild(newDiv);
        (window as any).hljs.highlightElement(codeElement);
    }

    function removeScripts(className: string) {
        parentDiv?.querySelectorAll(`.${className}`).forEach((el) => el.remove());
    }

    const checkboxItems = [
        "microsoftstore",
        "msstoreupdates",
        "onedrive",
        "debloatedge",
        "debloatbrave",
        "edge",
        "copilot",
        "widgets",
        "taskbarwidgets",
        "thirdparty",
        "extensions",
        "msapps",
        "xbox",
        "consumerfeatures",
        "recall",
        "clicktodo",
        "notepadrewrite",
        "paintai",
        "aiappxpackages",
        "aifiles",
        "iexplorer",
        "hyperv",
        "faxscan",
        "mediaplayer",
        "wsearch",
        "wtelemetry",
        "wsearchtelemetry",
        "officetelemetry",
        "appexperience",
        "windowsdrm",
        "cloudbasedspeech",
        "wfeedback",
        "handwriting",
        "targetads",

        "adobetelemetry",
        "nvidiatelemetry",
        "vscodetelemetry",
        "mediatelemetry",
        "powershelltelemetry",
        "ccleanertelemetry",
        "googleupdates",
        "adobeupdates",
        "defaultupdate",
        "securityupdate",
        "disableupdate",
        "deliveryoptimization",
        "meteredconnection",
        "driverupdates",

        "locationaccess",
        "cameraccess",
        "microphoneaccess",
        "systemaccess",
        "accinfoaccess",
        "contactsaccess",
        "callhistoryaccess",
        "messagingaccess",
        "notificationaccess",
        "emailaccess",
        "tasksaccess",
        "diagaccess",
        "voiceactivationaccess",
        "phoneaccess",
        "trustedaccess",
        "calendaraccess",
        "motionaccess",
        "radioaccess",
        "screenshotborderaccess",
        "recordingsaccess",
        "aigenerationaccess",
        "updatepause",
        "wpbt",
        "backgroundapps",
        "bitlocker",
        "cloudsync",
        "notificationtray",
        "activityfeed",
        "screenrecording",
        "automap",
        "default0user",
        "lockscreencamera",
        "biometrics",

        "googledns",
        "cloudflaredns",
        "quad9dns",
        "opendns",
        "adguardns",

        "cleantemp",
        "cleanmgr",
        "emptyrecycle",
        "browserhistory",
        "sfc",
        "dism",
        "resetnetwork",

        "balanced",
        "highperformance",
        "ultimateperformance",
        "powermanagement",
        "usbsuspending",
        "disktimeout",
        "manualservices",
        "transparency",
        "mousedelay",
        "hags",
        "ipv6",
        "storagesense",
        "faststartup",
        "disablehibernation",
        "limitdefender",
        "coreisolation",
        "disableprefetch",

        "fullscreenoptimizations",
        "windowedoptimizations",
        "mouseacc",
        "gamemode",
        "gamebar",

        "darkmode",
        "filextensions",
        "hiddenfiles",
        "classicmenu",
        "endtask",
        "recentapps",
        "settingshome",
        "homegallery",
        "mpo",
        "utctime",
        "taskbarleft",
        "stickykeys",
        "numlockstartup",
        "snapflyout",
        "detailedbsod",
        "verboselogon",
    ];

    const modules = import.meta.glob("../tweaks/*.ps1", {
        eager: true,
        query: "?raw",
        import: "default",
    }) as Record<string, string>;

    checkboxItems.forEach((id) => {
        const checkbox = document.getElementById(id);
        if (!checkbox) return;

        checkbox.addEventListener("change", () => {
            removeScripts(id);
            if (checkbox instanceof HTMLInputElement && checkbox.checked) {
                modules[`../tweaks/${id}.ps1`].split(/\r?\n/).forEach((tweak) => {
                    addScript(id, tweak);
                });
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
                        if (otherRadio !== radio) removeScripts(otherRadio.id);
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
        "consumerfeatures",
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
        "consumerfeatures",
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
        "screenrecording",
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
        "consumerfeatures",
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
        "screenrecording",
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

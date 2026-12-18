const appList = [
    // Drivers
    { id: "Intel", winget: "Intel.IntelDriverAndSupportAssistant", chocolatey: "intel-dsa" },
    { id: "NVIDIA", winget: "TechPowerUp.NVCleanstall", chocolatey: "nvidia-display-driver" },
    { id: "Ryzen", winget: "", chocolatey: "amd-ryzen-chipset" },

    // Browsers
    { id: "Brave", winget: "Brave.Brave", chocolatey: "brave" },
    { id: "Chrome", winget: "Google.Chrome", chocolatey: "googlechrome" },
    { id: "Chromium", winget: "Hibbiki.Chromium", chocolatey: "chromium" },
    { id: "Edge", winget: "Microsoft.Edge", chocolatey: "microsoft-edge" },
    { id: "Falkon", winget: "KDE.Falkon", chocolatey: "falkon" },
    { id: "Firefox", winget: "Mozilla.Firefox", chocolatey: "firefox" },
    { id: "FirefoxESR", winget: "Mozilla.Firefox.ESR", chocolatey: "FirefoxESR" },
    { id: "Floorp", winget: "Ablaze.Floorp", chocolatey: "floorp" },
    { id: "Helium", winget: "ImputNet.Helium", chocolatey: "helium" },
    { id: "LibreWolf", winget: "LibreWolf.LibreWolf", chocolatey: "librewolf" },
    { id: "Opera", winget: "Opera.Opera", chocolatey: "opera" },
    { id: "Palemoon", winget: "MoonchildProductions.PaleMoon", chocolatey: "palemoon" },
    { id: "Thorium", winget: "Alex313031.Thorium", chocolatey: "thorium" },
    { id: "Tor", winget: "TorProject.TorBrowser", chocolatey: "tor-browser" },
    { id: "Ungoogled", winget: "eloston.ungoogled-chromium", chocolatey: "ungoogled-chromium" },
    { id: "Vivaldi", winget: "Vivaldi.Vivaldi", chocolatey: "vivaldi" },
    { id: "Waterfox", winget: "Waterfox.Waterfox", chocolatey: "waterfox" },
    { id: "ZenBrowser", winget: "Zen-Team.Zen-Browser", chocolatey: "zen-browser" },

    // Compression
    { id: "7Zip", winget: "7zip.7zip", chocolatey: "7zip" },
    { id: "Bandizip", winget: "Bandisoft.Bandizip", chocolatey: "bandizip" },
    { id: "NanaZip", winget: "M2Team.NanaZip", chocolatey: "nanazip" },
    { id: "PeaZip", winget: "Giorgiotani.Peazip", chocolatey: "peazip" },
    { id: "WinRAR", winget: "RARLab.WinRAR", chocolatey: "winrar" },

    // Gaming
    { id: "Cemu", winget: "Cemu.Cemu", chocolatey: "cemu" },
    { id: "DS4Windows", winget: "Ryochan7.DS4Windows", chocolatey: "ds4windows" },
    { id: "EAApp", winget: "ElectronicArts.EADesktop", chocolatey: "ea-app" },
    { id: "EpicGames", winget: "EpicGames.EpicGamesLauncher", chocolatey: "epicgameslauncher" },
    { id: "FaceIT", winget: "FACEITLTD.FACEITClient", chocolatey: "faceit" },
    { id: "GeforceNOW", winget: "Nvidia.GeForceNow", chocolatey: "nvidia-geforce-now" },
    { id: "GOGGalaxy", winget: "GOG.Galaxy", chocolatey: "goggalaxy" },
    {
        id: "Heroic",
        winget: "HeroicGamesLauncher.HeroicGamesLauncher",
        chocolatey: "heroic-games-launcher",
    },
    { id: "ItchIo", winget: "ItchIo.Itch", chocolatey: "itch" },
    { id: "LGHub", winget: "Logitech.GHUB", chocolatey: "lghub" },
    { id: "Minecraft", winget: "Mojang.MinecraftLauncher", chocolatey: "minecraft-launcher" },
    { id: "Modrinth", winget: "Modrinth.ModrinthApp", chocolatey: "modrinth-app" },
    {
        id: "Moonlight",
        winget: "MoonlightGameStreamingProject.Moonlight",
        chocolatey: "moonlight-qt",
    },
    { id: "Parsec", winget: "Parsec.Parsec", chocolatey: "parsec" },
    { id: "PCSX2", winget: "PCSX2Team.PCSX2", chocolatey: "pcsx2" },
    { id: "PlayNite", winget: "Playnite.Playnite", chocolatey: "playnite" },
    { id: "PrismLauncher", winget: "PrismLauncher.PrismLauncher", chocolatey: "prismlauncher" },
    { id: "RetroArch", winget: "Libretro.RetroArch", chocolatey: "retroarch" },
    { id: "Steam", winget: "Valve.Steam", chocolatey: "steam" },
    { id: "Sunshine", winget: "LizardByte.Sunshine", chocolatey: "sunshine" },
    { id: "UbisoftConnect", winget: "Ubisoft.Connect", chocolatey: "ubisoft-connect" },

    // Utilities
    { id: "1Password", winget: "AgileBits.1Password", chocolatey: "1password" },
    {
        id: "ABDownloadManager",
        winget: "amir1376.ABDownloadManager",
        chocolatey: "ab-download-manager",
    },
    { id: "Afterburner", winget: "Guru3D.Afterburner", chocolatey: "msiafterburner" },
    { id: "AnyDesk", winget: "AnyDesk.AnyDesk", chocolatey: "anydesk" },
    { id: "AutoClicker", winget: "OPAutoClicker.OPAutoClicker", chocolatey: "autoclicker" },
    { id: "AutoHotkey", winget: "AutoHotkey.AutoHotkey", chocolatey: "autohotkey.install" },
    { id: "BitDefender", winget: "Bitdefender.Bitdefender", chocolatey: "bitdefenderavfree" },
    { id: "BitWarden", winget: "Bitwarden.Bitwarden", chocolatey: "bitwarden" },
    {
        id: "BulkCrapUninstaller",
        winget: "Klocman.BulkCrapUninstaller",
        chocolatey: "bulk-crap-uninstaller",
    },
    {
        id: "BulkRename",
        winget: "TGRMNSoftware.BulkRenameUtility",
        chocolatey: "bulkrenameutility",
    },
    { id: "CCleaner", winget: "Piriform.CCleaner", chocolatey: "ccleaner" },
    { id: "CoreTemp", winget: "ALCPU.CoreTemp", chocolatey: "coretemp" },
    { id: "CPU-Z", winget: "CPUID.CPU-Z", chocolatey: "cpu-z" },
    {
        id: "CrystalDiskInfo",
        winget: "CrystalDewWorld.CrystalDiskInfo",
        chocolatey: "crystaldiskinfo",
    },
    {
        id: "CrystalDiskMark",
        winget: "CrystalDewWorld.CrystalDiskMark",
        chocolatey: "crystaldiskmark",
    },
    { id: "DDU", winget: "Wagnardsoft.DisplayDriverUninstaller", chocolatey: "ddu" },
    { id: "Deskflow", winget: "Deskflow.Deskflow", chocolatey: "deskflow" },
    {
        id: "DISMTools",
        winget: "CodingWondersSoftware.DISMTools.Stable",
        chocolatey: "dismtools",
    },
    { id: "DropBox", winget: "Dropbox.Dropbox", chocolatey: "dropbox" },
    { id: "EnteAuth", winget: "ente-io.auth-desktop", chocolatey: "ente-auth" },
    { id: "Etcher", winget: "Balena.Etcher", chocolatey: "etcher" },
    { id: "Everything", winget: "voidtools.Everything", chocolatey: "everything" },
    { id: "FileConverter", winget: "AdrienAllard.FileConverter", chocolatey: "file-converter" },
    { id: "FilesApp", winget: "FilesCommunity.Files", chocolatey: "files" },
    { id: "FlowLauncher", winget: "Flow-Launcher.Flow-Launcher", chocolatey: "flow-launcher" },
    { id: "Flux", winget: "flux.flux", chocolatey: "f.lux" },
    { id: "FXSound", winget: "FxSound.FxSound", chocolatey: "fxsound" },
    { id: "GlazeWM", winget: "glzr-io.glazewm", chocolatey: "glazewm" },
    { id: "GoogleDrive", winget: "Google.GoogleDrive", chocolatey: "googledrive" },
    { id: "GPU-Z", winget: "TechPowerUp.GPU-Z", chocolatey: "gpu-z" },
    { id: "gsudo", winget: "gerardog.gsudo", chocolatey: "gsudo" },
    { id: "HWInfo", winget: "REALiX.HWiNFO", chocolatey: "hwinfo" },
    { id: "HWMonitor", winget: "CPUID.HWMonitor", chocolatey: "hwmonitor" },
    {
        id: "IDM",
        winget: "Tonec.InternetDownloadManager",
        chocolatey: "internet-download-manager",
    },
    { id: "ImgBurn", winget: "LIGHTNINGUK.ImgBurn", chocolatey: "imgburn" },
    { id: "JDownloader", winget: "AppWork.JDownloader", chocolatey: "jdownloader" },
    { id: "KeePass", winget: "DominikReichl.KeePass", chocolatey: "keepass" },
    { id: "KeePassXC", winget: "KeePassXCTeam.KeePassXC", chocolatey: "keepassxc" },
    { id: "LocalSend", winget: "LocalSend.LocalSend", chocolatey: "localsend.install" },
    { id: "MEGASync", winget: "Mega.MEGASync", chocolatey: "megasync" },
    { id: "ModernFlyouts", winget: "ModernFlyouts.ModernFlyouts", chocolatey: "modernflyouts" },
    { id: "MSEdgeRedirect", winget: "rcmaehl.MSEdgeRedirect", chocolatey: "msedgeredirect" },
    {
        id: "NextcloudClient",
        winget: "Nextcloud.NextcloudDesktop",
        chocolatey: "nextcloud-client",
    },
    { id: "NTLite", winget: "Nlitesoft.NTLite", chocolatey: "ntlite-free" },
    { id: "OFGB", winget: "xM4ddy.OFGB", chocolatey: "ofgb" },
    { id: "OpenRGB", winget: "OpenRGB.OpenRGB", chocolatey: "openrgb" },
    {
        id: "PartitionWizard",
        winget: "MiniTool.PartitionWizard.Free",
        chocolatey: "partitionwizard",
    },
    { id: "ProcessLasso", winget: "BitSum.ProcessLasso", chocolatey: "plasso" },
    { id: "ProtonAuth", winget: "Proton.ProtonAuthenticator", chocolatey: "protonauth" },
    { id: "ProtonDrive", winget: "Proton.ProtonDrive", chocolatey: "protondrive" },
    { id: "ProtonMail", winget: "Proton.ProtonMail", chocolatey: "protonmail" },
    { id: "ProtonPass", winget: "Proton.ProtonPass", chocolatey: "protonpass" },
    { id: "qBitTorrent", winget: "qBittorrent.qBittorrent", chocolatey: "qbittorrent" },
    { id: "QuickLook", winget: "QL-Win.QuickLook", chocolatey: "quicklook" },
    { id: "Rainmeter", winget: "Rainmeter.Rainmeter", chocolatey: "rainmeter" },
    { id: "Recuva", winget: "Piriform.Recuva", chocolatey: "recuva" },
    { id: "Revo", winget: "RevoUninstaller.RevoUninstaller", chocolatey: "revo-uninstaller" },
    { id: "Rufus", winget: "Rufus.Rufus", chocolatey: "rufus" },
    { id: "RustDesk", winget: "", chocolatey: "rustdesk.install" },
    { id: "SDIO", winget: "GlennDelahoy.SnappyDriverInstallerOrigin", chocolatey: "sdio" },
    { id: "Shell", winget: "Nilesoft.Shell", chocolatey: "nilesoft-shell" },
    {
        id: "SnappyDriver",
        winget: "samlab-ws.SnappyDriverInstaller",
        chocolatey: "snappy-driver-installer",
    },
    { id: "Speccy", winget: "Piriform.Speccy", chocolatey: "speccy" },
    { id: "StartAllBack", winget: "StartIsBack.StartAllBack", chocolatey: "startallback" },
    { id: "Syncthing", winget: "Syncthing.Syncthing", chocolatey: "syncthing" },
    { id: "SyncTrayzor", winget: "GermanCoding.SyncTrayzor", chocolatey: "synctrayzor" },
    { id: "SystemInformer", winget: "WinsiderSS.SystemInformer", chocolatey: "systeminformer" },
    { id: "TeamViewer", winget: "TeamViewer.TeamViewer", chocolatey: "teamviewer" },
    { id: "TotalCommander", winget: "Ghisler.TotalCommander", chocolatey: "totalcommander" },
    {
        id: "TransluscentTB",
        winget: "CharlesMilette.TranslucentTB",
        chocolatey: "translucenttb",
    },
    { id: "TreeSize", winget: "JAMSoftware.TreeSize.Free", chocolatey: "treesizefree" },
    { id: "TwinkleTray", winget: "xanderfrangos.twinkletray", chocolatey: "twinkle-tray" },
    { id: "UniGetUI", winget: "Devolutions.UniGetUI", chocolatey: "unigetui" },
    { id: "Ventoy", winget: "Ventoy.Ventoy", chocolatey: "ventoy" },
    { id: "VirtualBox", winget: "Oracle.VirtualBox", chocolatey: "virtualbox" },
    { id: "WinDirStat", winget: "WinDirStat.WinDirStat", chocolatey: "windirstat" },
    { id: "WindHawk", winget: "RamenSoftware.Windhawk", chocolatey: "windhawk" },
    { id: "WizTree", winget: "AntibodySoftware.WizTree", chocolatey: "wiztree" },

    // Pro Tools
    {
        id: "AdvancedIpScanner",
        winget: "Famatech.AdvancedIPScanner",
        chocolatey: "advanced-ip-scanner",
    },
    { id: "AngryIpScanner", winget: "angryziber.AngryIPScanner", chocolatey: "angryip" },
    { id: "FileZilla", winget: "", chocolatey: "filezilla" },
    { id: "MobaXterm", winget: "Mobatek.MobaXterm", chocolatey: "mobaxterm" },
    { id: "MullvadVPN", winget: "MullvadVPN.MullvadVPN", chocolatey: "mullvad-app" },
    { id: "NetBird", winget: "Netbird.Netbird", chocolatey: "netbird" },
    { id: "Nmap", winget: "Insecure.Nmap", chocolatey: "nmap" },
    { id: "NordVPN", winget: "NordSecurity.NordVPN", chocolatey: "nordvpn" },
    { id: "OpenVPN", winget: "OpenVPNTechnologies.OpenVPN", chocolatey: "openvpn" },
    { id: "ProtonVPN", winget: "Proton.ProtonVPN", chocolatey: "protonvpn" },
    { id: "PuTTY", winget: "PuTTY.PuTTY", chocolatey: "putty" },
    { id: "SimpleWall", winget: "Henry++.simplewall", chocolatey: "simplewall" },
    { id: "Tailscale", winget: "Tailscale.Tailscale", chocolatey: "tailscale" },
    { id: "Termius", winget: "Termius.Termius", chocolatey: "termius" },
    { id: "TightVNC", winget: "GlavSoft.TightVNC", chocolatey: "TightVNC" },
    { id: "WinSCP", winget: "WinSCP.WinSCP", chocolatey: "winscp" },
    { id: "WireGuard", winget: "WireGuard.WireGuard", chocolatey: "wireguard" },
    { id: "WireShark", winget: "WiresharkFoundation.Wireshark", chocolatey: "wireshark" },

    // Microsoft Tools
    { id: "Autoruns", winget: "Microsoft.Sysinternals.Autoruns", chocolatey: "autoruns" },
    {
        id: "NET10Runtime",
        winget: "Microsoft.DotNet.DesktopRuntime.10",
        chocolatey: "dotnet-10.0-runtime",
    },
    {
        id: "NET6Runtime",
        winget: "Microsoft.DotNet.DesktopRuntime.6",
        chocolatey: "dotnet-6.0-runtime",
    },
    {
        id: "NET9Runtime",
        winget: "Microsoft.DotNet.DesktopRuntime.9",
        chocolatey: "dotnet-9.0-runtime",
    },
    { id: "Nuget", winget: "Microsoft.NuGet", chocolatey: "nuget.commandline" },
    { id: "OneDrive", winget: "Microsoft.OneDrive", chocolatey: "onedrive" },
    { id: "PowerBI", winget: "Microsoft.PowerBI", chocolatey: "powerbi" },
    { id: "PowerShell", winget: "Microsoft.PowerShell", chocolatey: "powershell-core" },
    { id: "PowerToys", winget: "Microsoft.PowerToys", chocolatey: "powertoys" },
    {
        id: "ProcessExplorer",
        winget: "Microsoft.Sysinternals.ProcessExplorer",
        chocolatey: "procexp",
    },
    {
        id: "ProcessMonitor",
        winget: "Microsoft.Sysinternals.ProcessMonitor",
        chocolatey: "procmon",
    },
    { id: "RDCMan", winget: "Microsoft.Sysinternals.RDCMan", chocolatey: "rdcman" },
    { id: "TCPView", winget: "Microsoft.Sysinternals.TCPView", chocolatey: "tcpview" },
    { id: "vcredist", winget: "Microsoft.VCRedist.2015+.x64", chocolatey: "vcredist140" },
    { id: "vcredist2015", winget: "Microsoft.VCRedist.2015+.x86", chocolatey: "vcredist2015" },
    {
        id: "WinTerminal",
        winget: "Microsoft.WindowsTerminal",
        chocolatey: "microsoft-windows-terminal",
    },

    // Media
    { id: "AIMP", winget: "AIMP.AIMP", chocolatey: "aimp" },
    { id: "Audacity", winget: "Audacity.Audacity", chocolatey: "audacity" },
    { id: "Clementine", winget: "Clementine.Clementine", chocolatey: "clementine" },
    { id: "DarkTable", winget: "darktable.darktable", chocolatey: "darktable" },
    { id: "digiKam", winget: "KDE.digiKam", chocolatey: "digikam" },
    { id: "EarTrumpet", winget: "File-New-Project.EarTrumpet", chocolatey: "eartrumpet" },
    { id: "EqualizerAPO", winget: "", chocolatey: "equalizerapo" },
    { id: "FFmpeg", winget: "Gyan.FFmpeg", chocolatey: "ffmpeg" },
    { id: "Flameshot", winget: "Flameshot.Flameshot", chocolatey: "flameshot" },
    { id: "foobar2000", winget: "PeterPawlowski.foobar2000", chocolatey: "foobar2000" },
    { id: "FreeCAD", winget: "FreeCAD.FreeCAD", chocolatey: "freecad" },
    { id: "HandBrake", winget: "HandBrake.HandBrake", chocolatey: "handbrake" },
    { id: "Harmonoid", winget: "Harmonoid.Harmonoid", chocolatey: "" },
    { id: "ImageGlass", winget: "DuongDieuPhap.ImageGlass", chocolatey: "imageglass" },
    { id: "IrfanView", winget: "IrfanSkiljan.IrfanView", chocolatey: "irfanview" },
    { id: "iTunes", winget: "Apple.iTunes", chocolatey: "itunes" },
    { id: "Jellyfin", winget: "Jellyfin.Server", chocolatey: "jellyfin" },
    {
        id: "JellyfinMediaPlayer",
        winget: "Jellyfin.JellyfinMediaPlayer",
        chocolatey: "jellyfin-media-player",
    },
    { id: "JPEGView", winget: "sylikc.JPEGView", chocolatey: "jpegview" },
    {
        id: "KLite",
        winget: "CodecGuide.K-LiteCodecPack.Basic",
        chocolatey: "k-litecodecpackbasic",
    },
    {
        id: "KLiteStandard",
        winget: "CodecGuide.K-LiteCodecPack.Standard",
        chocolatey: "k-litecodecpack-standard",
    },
    { id: "Kodi", winget: "XBMCFoundation.Kodi", chocolatey: "kodi" },
    { id: "LMMS", winget: "LMMS.LMMS", chocolatey: "lmms" },
    { id: "MediaInfo", winget: "MediaArea.MediaInfo.GUI", chocolatey: "mediainfo" },
    { id: "MediaMonkey", winget: "VentisMedia.MediaMonkey.5", chocolatey: "mediamonkey" },
    { id: "Mp3tag", winget: "FlorianHeidenreich.Mp3tag", chocolatey: "mp3tag" },
    { id: "MPCHC", winget: "clsid2.mpc-hc", chocolatey: "mpc-hc-clsid2" },
    { id: "MuseScore", winget: "Musescore.Musescore", chocolatey: "musescore" },
    { id: "MusicBee", winget: "", chocolatey: "musicbee" },
    { id: "Nomacs", winget: "nomacs.nomacs", chocolatey: "nomacs" },
    { id: "OBS", winget: "OBSProject.OBSStudio", chocolatey: "obs-studio" },
    { id: "OpenShot", winget: "OpenShot.OpenShot", chocolatey: "openshot" },
    { id: "PaintNET", winget: "dotPDN.PaintDotNet", chocolatey: "paint.net" },
    { id: "Plex", winget: "Plex.Plex", chocolatey: "plex" },
    { id: "PotPlayer", winget: "Daum.PotPlayer", chocolatey: "potplayer" },
    { id: "Reaper", winget: "Cockos.REAPER", chocolatey: "reaper" },
    { id: "ScreenToGif", winget: "NickeManarin.ScreenToGif", chocolatey: "screentogif" },
    { id: "Shotcut", winget: "Meltytech.Shotcut", chocolatey: "shotcut" },
    { id: "Spicetify", winget: "Spicetify.Spicetify", chocolatey: "spicetify-cli" },
    { id: "Spotify", winget: "Spotify.Spotify", chocolatey: "spotify" },
    { id: "Stremio", winget: "Stremio.Stremio", chocolatey: "stremio" },
    { id: "TagScanner", winget: "SergeySerkov.TagScanner", chocolatey: "tagscanner" },
    { id: "Tidal", winget: "TIDALMusicAS.TIDAL", chocolatey: "tidal" },
    { id: "VLC", winget: "VideoLAN.VLC", chocolatey: "vlc" },
    { id: "VoiceMeeter", winget: "VB-Audio.Voicemeeter", chocolatey: "voicemeeter" },
    { id: "XnViewMP", winget: "XnSoft.XnViewMP", chocolatey: "xnviewmp" },
    { id: "yt-dlp", winget: "yt-dlp.yt-dlp", chocolatey: "yt-dlp" },

    // Communication
    { id: "Beeper", winget: "Beeper.Beeper", chocolatey: "beeper-app" },
    { id: "BetterBird", winget: "Betterbird.Betterbird", chocolatey: "betterbird" },
    { id: "Chatterino", winget: "ChatterinoTeam.Chatterino", chocolatey: "chatterino" },
    { id: "Discord", winget: "Discord.Discord", chocolatey: "discord" },
    { id: "Dorion", winget: "SpikeHD.Dorion", chocolatey: "dorion" },
    { id: "Element", winget: "Element.Element", chocolatey: "element-desktop" },
    { id: "eMClient", winget: "eMClient.eMClient", chocolatey: "em-client" },
    { id: "Ferdium", winget: "Ferdium.Ferdium", chocolatey: "ferdium" },
    { id: "Hexchat", winget: "HexChat.HexChat", chocolatey: "hexchat" },
    { id: "Jami", winget: "SFLinux.Jami", chocolatey: "jami" },
    { id: "Line", winget: "LINE.LINE", chocolatey: "line" },
    { id: "Linphone", winget: "BelledonneCommunications.Linphone", chocolatey: "linphone" },
    { id: "Mumble", winget: "Mumble.Mumble.Client", chocolatey: "mumble" },
    { id: "Pidgin", winget: "Pidgin.Pidgin", chocolatey: "pidgin" },
    { id: "qTox", winget: "Tox.qTox", chocolatey: "qtox" },
    { id: "Signal", winget: "OpenWhisperSystems.Signal", chocolatey: "signal" },
    { id: "Slack", winget: "SlackTechnologies.Slack", chocolatey: "slack" },
    { id: "Teams", winget: "Microsoft.Teams", chocolatey: "microsoft-teams" },
    { id: "TeamSpeak", winget: "TeamSpeakSystems.TeamSpeakClient", chocolatey: "teamspeak" },
    { id: "Telegram", winget: "Telegram.TelegramDesktop", chocolatey: "telegram" },
    { id: "Thunderbird", winget: "Mozilla.Thunderbird", chocolatey: "thunderbird" },
    { id: "Viber", winget: "Rakuten.Viber", chocolatey: "viber" },
    { id: "Webex", winget: "Cisco.Webex", chocolatey: "webex" },
    { id: "Zoom", winget: "Zoom.Zoom", chocolatey: "zoom" },
    { id: "Zulip", winget: "Zulip.Zulip", chocolatey: "zulip" },

    // Imaging
    { id: "Blender", winget: "BlenderFoundation.Blender", chocolatey: "blender" },
    { id: "Figma", winget: "Figma.Figma", chocolatey: "figma" },
    { id: "GIMP", winget: "GIMP.GIMP", chocolatey: "gimp" },
    { id: "Greenshot", winget: "Greenshot.Greenshot", chocolatey: "greenshot" },
    { id: "inkScape", winget: "Inkscape.Inkscape", chocolatey: "inkscape" },
    { id: "KdenLive", winget: "KDE.Kdenlive", chocolatey: "kdenlive" },
    { id: "Krita", winget: "KDE.Krita", chocolatey: "krita" },
    { id: "LightShot", winget: "Skillbrains.Lightshot", chocolatey: "lightshot" },
    { id: "ShareX", winget: "ShareX.ShareX", chocolatey: "sharex" },

    // Documents
    { id: "AdobeReader", winget: "Adobe.Acrobat.Reader.64-bit", chocolatey: "adobereader" },
    { id: "AFFiNE", winget: "ToEverything.AFFiNE", chocolatey: "affine-client" },
    { id: "Anki", winget: "Anki.Anki", chocolatey: "anki" },
    { id: "Calibre", winget: "calibre.calibre", chocolatey: "calibre" },
    { id: "DrawIO", winget: "JGraph.Draw", chocolatey: "drawio" },
    { id: "FoxItReader", winget: "Foxit.FoxitReader", chocolatey: "foxitreader" },
    { id: "Joplin", winget: "Joplin.Joplin", chocolatey: "joplin" },
    {
        id: "LibreOffice",
        winget: "TheDocumentFoundation.LibreOffice",
        chocolatey: "libreoffice-fresh",
    },
    { id: "LogSeq", winget: "Logseq.Logseq", chocolatey: "logseq" },
    { id: "NAPS2", winget: "Cyanfish.NAPS2", chocolatey: "naps2" },
    { id: "Notion", winget: "Notion.Notion", chocolatey: "notion" },
    { id: "Obsidian", winget: "Obsidian.Obsidian", chocolatey: "obsidian" },
    { id: "Okular", winget: "KDE.Okular", chocolatey: "okular" },
    { id: "OnlyOffice", winget: "ONLYOFFICE.DesktopEditors", chocolatey: "onlyoffice" },
    { id: "OpenOffice", winget: "Apache.OpenOffice", chocolatey: "openoffice" },
    { id: "PDF24", winget: "geeksoftwareGmbH.PDF24Creator", chocolatey: "pdf24" },
    { id: "PDFGear", winget: "PDFgear.PDFgear", chocolatey: "pdfgear" },
    { id: "PDFSam", winget: "PDFsam.PDFsam", chocolatey: "pdfsam" },
    {
        id: "PDFXChangeEditor",
        winget: "TrackerSoftware.PDF-XChangeEditor",
        chocolatey: "pdfxchangeeditor",
    },
    { id: "QOwnNotes", winget: "pbek.QOwnNotes", chocolatey: "qownnotes" },
    { id: "simplenote", winget: "Automattic.Simplenote", chocolatey: "simplenote" },
    { id: "SumatraPDF", winget: "SumatraPDF.SumatraPDF", chocolatey: "sumatrapdf" },
    { id: "WinMerge", winget: "WinMerge.WinMerge", chocolatey: "winmerge" },
    { id: "Xournal", winget: "Xournal++.Xournal++", chocolatey: "xournalplusplus" },
    { id: "Zotero", winget: "DigitalScholar.Zotero", chocolatey: "zotero" },

    // Security
    { id: "Avast", winget: "", chocolatey: "avastfreeantivirus" },
    { id: "AVG", winget: "", chocolatey: "avgantivirusfree" },
    { id: "ClamAV", winget: "Cisco.ClamAV", chocolatey: "clamav" },
    { id: "Cryptomator", winget: "Cryptomator.Cryptomator", chocolatey: "cryptomator" },
    { id: "ESET", winget: "ESET.Nod32", chocolatey: "eset-nod32-antivirus" },
    { id: "Kaspersky", winget: "", chocolatey: "kav" },
    { id: "MalwareBytes", winget: "Malwarebytes.Malwarebytes", chocolatey: "malwarebytes" },
    { id: "VeraCrypt", winget: "IDRIX.VeraCrypt", chocolatey: "veracrypt" },

    // For Developers
    { id: "Aegisub", winget: "Aegisub.Aegisub", chocolatey: "aegisub" },
    { id: "Alacritty", winget: "Alacritty.Alacritty", chocolatey: "alacritty" },
    { id: "Anaconda3", winget: "Anaconda.Anaconda3", chocolatey: "anaconda3" },
    { id: "AndroidStudio", winget: "Google.AndroidStudio", chocolatey: "androidstudio" },
    { id: "AWSCLI", winget: "Amazon.AWSCLI", chocolatey: "awscli" },
    { id: "AzureCLI", winget: "Microsoft.AzureCLI", chocolatey: "azure-cli" },
    { id: "Bat", winget: "sharkdp.bat", chocolatey: "bat" },
    { id: "Bruno", winget: "Bruno.Bruno", chocolatey: "bruno" },
    { id: "Bun", winget: "Oven-sh.Bun", chocolatey: "bun" },
    { id: "Claude", winget: "Anthropic.Claude", chocolatey: "claude" },
    { id: "ClaudeCode", winget: "Anthropic.ClaudeCode", chocolatey: "claude-code" },
    { id: "Clink", winget: "chrisant996.Clink", chocolatey: "clink-maintained" },
    { id: "CloudflareWarp", winget: "Cloudflare.Warp", chocolatey: "warp" },
    { id: "CMake", winget: "Kitware.CMake", chocolatey: "cmake" },
    { id: "Codex", winget: "OpenAI.Codex", chocolatey: "codex" },
    { id: "Corretto25", winget: "Amazon.Corretto.25.JDK", chocolatey: "corretto25jdk" },
    { id: "Corretto8", winget: "Amazon.Corretto.8.JDK", chocolatey: "corretto8jdk" },
    { id: "Cursor", winget: "Anysphere.Cursor", chocolatey: "cursoride" },
    { id: "DBeaver", winget: "DBeaver.DBeaver.Community", chocolatey: "dbeaver" },
    { id: "Deno", winget: "DenoLand.Deno", chocolatey: "deno" },
    { id: "Docker", winget: "Docker.DockerDesktop", chocolatey: "docker-desktop" },
    { id: "Fd", winget: "sharkdp.fd", chocolatey: "fd" },
    { id: "FNM", winget: "Schniz.fnm", chocolatey: "fnm" },
    { id: "Fzf", winget: "junegunn.fzf", chocolatey: "fzf" },
    { id: "Git", winget: "Git.Git", chocolatey: "git" },
    {
        id: "GitExtensions",
        winget: "GitExtensionsTeam.GitExtensions",
        chocolatey: "gitextensions",
    },
    { id: "GitHub", winget: "GitHub.GitHubDesktop", chocolatey: "github-desktop" },
    { id: "GitHubCLI", winget: "GitHub.cli", chocolatey: "gh" },
    { id: "GitKraken", winget: "Axosoft.GitKraken", chocolatey: "gitkraken" },
    { id: "Go", winget: "GoLang.Go", chocolatey: "go" },
    { id: "Godot", winget: "GodotEngine.GodotEngine", chocolatey: "godot" },
    { id: "HeidiSQL", winget: "HeidiSQL.HeidiSQL", chocolatey: "heidisql" },
    { id: "Helm", winget: "Helm.Helm", chocolatey: "kubernetes-helm" },
    { id: "HugoExtended", winget: "Hugo.Hugo.Extended", chocolatey: "hugo-extended" },
    { id: "HxD", winget: "MHNexus.HxD", chocolatey: "HxD" },
    {
        id: "IntelliJ",
        winget: "JetBrains.IntelliJIDEA.Community",
        chocolatey: "intellijidea-community",
    },
    { id: "Java", winget: "Oracle.JavaRuntimeEnvironment", chocolatey: "javaruntime" },
    { id: "JetBrainsToolbox", winget: "JetBrains.Toolbox", chocolatey: "jetbrainstoolbox" },
    { id: "Jq", winget: "jqlang.jq", chocolatey: "jq" },
    { id: "Kubectl", winget: "Kubernetes.kubectl", chocolatey: "kubernetes-cli" },
    { id: "Lazygit", winget: "JesseDuffield.lazygit", chocolatey: "lazygit" },
    { id: "LLVM", winget: "LLVM.LLVM", chocolatey: "llvm" },
    { id: "Lua", winget: "rjpcomputing.luaforwindows", chocolatey: "lua" },
    { id: "Miniconda", winget: "Anaconda.Miniconda3", chocolatey: "miniconda3" },
    { id: "MSYS2", winget: "MSYS2.MSYS2", chocolatey: "msys2" },
    { id: "Neovim", winget: "Neovim.Neovim", chocolatey: "neovim" },
    {
        id: "NET48",
        winget: "Microsoft.DotNet.Framework.DeveloperPack_4",
        chocolatey: "netfx-4.8",
    },
    { id: "NET8", winget: "Microsoft.DotNet.DesktopRuntime.8", chocolatey: "dotnet" },
    { id: "NodeJS", winget: "OpenJS.NodeJS", chocolatey: "nodejs" },
    { id: "NodeJSLTS", winget: "OpenJS.NodeJS.LTS", chocolatey: "nodejs-lts" },
    { id: "Notepad++", winget: "Notepad++.Notepad++", chocolatey: "notepadplusplus" },
    { id: "OhMyPosh", winget: "JanDeDobbeleer.OhMyPosh", chocolatey: "oh-my-posh" },
    { id: "Ollama", winget: "Ollama.Ollama", chocolatey: "ollama" },
    { id: "Pnpm", winget: "pnpm.pnpm", chocolatey: "pnpm" },
    { id: "PodmanDesktop", winget: "RedHat.Podman-Desktop", chocolatey: "podman-desktop" },
    { id: "Postman", winget: "Postman.Postman", chocolatey: "postman" },
    { id: "Pulsar", winget: "Pulsar-Edit.Pulsar", chocolatey: "pulsar" },
    { id: "PyCharm", winget: "JetBrains.PyCharm.Community", chocolatey: "pycharm-community" },
    { id: "Python3", winget: "Python.Python.3.10", chocolatey: "python3" },
    { id: "Ripgrep", winget: "BurntSushi.ripgrep.MSVC", chocolatey: "ripgrep" },
    { id: "Ruby", winget: "RubyInstallerTeam.Ruby.4.0", chocolatey: "ruby" },
    { id: "Rust", winget: "Rustlang.Rustup", chocolatey: "rust" },
    { id: "Starship", winget: "Starship.Starship", chocolatey: "starship" },
    { id: "SublimeText", winget: "SublimeHQ.SublimeText.3", chocolatey: "sublimetext3" },
    { id: "Temurin21", winget: "EclipseAdoptium.Temurin.21.JDK", chocolatey: "temurin21" },
    { id: "Terraform", winget: "Hashicorp.Terraform", chocolatey: "terraform" },
    { id: "UnityHub", winget: "Unity.UnityHub", chocolatey: "unityhub" },
    { id: "UV", winget: "astral-sh.uv", chocolatey: "uv" },
    { id: "Vagrant", winget: "Hashicorp.Vagrant", chocolatey: "vagrant" },
    {
        id: "VS2022",
        winget: "Microsoft.VisualStudio.2022.Community",
        chocolatey: "visualstudio2022community",
    },
    {
        id: "VS2026",
        winget: "Microsoft.VisualStudio.Community",
        chocolatey: "visualstudio2026community",
    },
    { id: "VSCode", winget: "Microsoft.VisualStudioCode", chocolatey: "vscode" },
    { id: "VSCodium", winget: "VSCodium.VSCodium", chocolatey: "vscodium" },
    { id: "WezTerm", winget: "wez.wezterm", chocolatey: "wezterm" },
    { id: "WSL2", winget: "Microsoft.WSL", chocolatey: "wsl2" },
    { id: "Yarn", winget: "Yarn.Yarn", chocolatey: "yarn" },
    { id: "Zed", winget: "ZedIndustries.Zed", chocolatey: "zed" },
];

function appInstall(manager: "chocolatey" | "winget") {
    if (!window.manualURLs) {
        window.manualURLs = [];
    }

    function getCheckedUrls() {
        return appList
            .filter((app) => {
                const element = document.getElementById(app.id);
                return element instanceof HTMLInputElement && element.checked;
            })
            .map((app) => app[manager]);
    }

    const checkedUrls = getCheckedUrls();
    const allUrls = [...checkedUrls, ...(window.manualURLs ?? [])];
    const finalURL = allUrls
        .filter((url) => url && url.trim() !== "")
        .map((url) => `\\"${url}\\"`)
        .join(", ");

    const refreshEnv =
        '$env:Path = [System.Environment]::GetEnvironmentVariable(\\"Path\\",\\"Machine\\") + \\";\\" + [System.Environment]::GetEnvironmentVariable(\\"Path\\",\\"User\\")';

    let command;
    if (manager === "winget") {
        command =
            `Start-Process powershell.exe -ArgumentList '-NoProfile -NoLogo -NoExit -Command ` +
            `$apps = @(${finalURL}); ` +
            `foreach ($app in $apps) { winget install $app --accept-source-agreements --accept-package-agreements --force }'`;
    } else {
        command =
            `Start-Process powershell.exe -ArgumentList '-NoProfile -NoLogo -NoExit -Command ` +
            `${refreshEnv}; ` +
            `$apps = @(${finalURL}); ` +
            `foreach ($app in $apps) { choco install $app -y --force --ignorepackageexitcodes }'`;
    }

    const divInstall = document.querySelector(".div-install") as HTMLDivElement;
    const chocolateyContainer = document.querySelector(".chocolatey-container") as HTMLDivElement;
    const wingetContainer = document.querySelector(".winget-container") as HTMLDivElement;

    divInstall.style.display = allUrls.length > 0 ? "block" : "none";

    if (manager === "winget") {
        wingetContainer.style.display = allUrls.length > 0 ? "block" : "none";
        chocolateyContainer.style.display = "none";
    } else {
        chocolateyContainer.style.display = allUrls.length > 0 ? "block" : "none";
        wingetContainer.style.display = "none";
    }

    const commandDisplay = document.querySelector(".commandDisplay");
    if (commandDisplay) commandDisplay.textContent = command;

    const installingApps = document.querySelector(".installingApps");
    if (installingApps) installingApps.textContent = allUrls.join(", ");

    const manualList = document.getElementById("manualList");
    if (window.manualURLs.length > 0 && manualList) {
        manualList.innerHTML = "Manual packages added: " + window.manualURLs.join(" | ");
    }
}

const packageManagerDropdown = document.getElementById("packageManager") as HTMLInputElement;
let selectedPackageManager = packageManagerDropdown.value;

appInstall(packageManagerDropdown.value === "winget" ? "winget" : "chocolatey");

// Package manager listener
packageManagerDropdown?.addEventListener("change", () => {
    if (packageManagerDropdown.value === selectedPackageManager) return;

    if (packageManagerDropdown.value === "chocolatey") {
        appInstall("chocolatey");
        window.notify(window.t["notify.chocolatey.title"], window.t["notify.chocolatey.desc"]);
    } else {
        appInstall("winget");
        window.notify(window.t["notify.winget.title"], window.t["notify.winget.desc"]);
    }

    selectedPackageManager = packageManagerDropdown.value;
});

function isValidManualId(manualId: string) {
    return /^[A-Za-z0-9._+\-]+$/.test(manualId);
}

// Add manual ID button
document.getElementById("addApp")?.addEventListener("click", () => {
    const manualInput = document.getElementById("manualInput") as HTMLInputElement;
    const manualList = document.getElementById("manualList");
    if (!manualInput || !manualList) return;

    const inputValue = manualInput.value.trim();

    if (!isValidManualId(inputValue)) {
        manualList.innerHTML = "Please enter a valid package ID.";
        return;
    }
    if (window.manualURLs) window.manualURLs.push(inputValue);
    manualInput.value = "";

    if (selectedPackageManager === "chocolatey") {
        appInstall("chocolatey");
    } else if (selectedPackageManager === "winget") {
        appInstall("winget");
    }
});

// App checkbox listeners
const apps = document.querySelectorAll('[js-target="install"]');
apps.forEach((app) => {
    app.addEventListener("change", () => {
        if (selectedPackageManager === "chocolatey") {
            appInstall("chocolatey");
        } else if (selectedPackageManager === "winget") {
            appInstall("winget");
        }
    });
});

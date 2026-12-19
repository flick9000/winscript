#[tauri::command]
fn get_accent_color() -> Result<String, String> {
    #[cfg(windows)]
    {
        use windows::UI::ViewManagement::{UIColorType, UISettings};

        let s = UISettings::new().map_err(|e| e.to_string())?;

        let fg = s
            .GetColorValue(UIColorType::Foreground)
            .map_err(|e| e.to_string())?;
        let is_dark = (fg.R as u32 + fg.G as u32 + fg.B as u32) > 3 * 128;

        let shade = if is_dark {
            UIColorType::AccentLight2
        } else {
            UIColorType::AccentDark1
        };

        let c = s.GetColorValue(shade).map_err(|e| e.to_string())?;
        Ok(format!("#{:02X}{:02X}{:02X}", c.R, c.G, c.B))
    }
}

#[cfg_attr(mobile, tauri::mobile_entry_point)]
pub fn run() {
    tauri::Builder::default()
        .plugin(tauri_plugin_cli::init())
        .plugin(tauri_plugin_opener::init())
        .plugin(tauri_plugin_updater::Builder::new().build())
        .plugin(tauri_plugin_dialog::init())
        .plugin(tauri_plugin_os::init())
        .plugin(tauri_plugin_fs::init())
        .plugin(tauri_plugin_shell::init())
        .invoke_handler(tauri::generate_handler![get_accent_color])
        .setup(|app| {
            if cfg!(debug_assertions) {
                app.handle().plugin(
                    tauri_plugin_log::Builder::default()
                        .level(log::LevelFilter::Info)
                        .build(),
                )?;
            }
            Ok(())
        })
        .run(tauri::generate_context!())
        .expect("error while running tauri application");
}

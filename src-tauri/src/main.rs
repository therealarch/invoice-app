#![cfg_attr(not(debug_assertions), windows_subsystem = "windows")]

// Opens the system print dialog, where "Save as PDF" produces the file.
#[tauri::command]
fn print_page(window: tauri::WebviewWindow) -> Result<(), String> {
    window.print().map_err(|e| e.to_string())
}

fn main() {
    tauri::Builder::default()
        .invoke_handler(tauri::generate_handler![print_page])
        .run(tauri::generate_context!())
        .expect("failed to start app");
}

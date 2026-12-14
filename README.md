# Invoice App (Tauri 2)
Quick try: open `src/index.html` in Chrome or Edge.

Desktop app: install Node and Rust (https://tauri.app/start/prerequisites/), then
    npm install
    npm run dev      # run
    npm run build    # installer in src-tauri/target/release/bundle

PDF: Export PDF > choose "Save as PDF" (or "Microsoft Print to PDF"), paper A4, margins None, headers and footers off.
Records live on this computer only, inside the app. The browser version keeps its own separate records.

One-step setup: Windows, double-click setup.bat. macOS/Linux, run: bash setup.sh

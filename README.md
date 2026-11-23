## Install draw.io Desktop

Download and install draw.io Desktop for your operating system. [Official download instructions](https://www.drawio.com/docs/manual/editor/offline/)

## Edit the circuit

1. Launch draw.io Desktop and open `e72_2026nov_circuit.drawio` with **File → Open**.
2. Edit the circuit and save it.

For the 2025 circuit, open `e72_2025nov_circuit.drawio`.

## Export a PNG from the terminal

Run the script from the repository root to regenerate `e72_2026nov_circuit.png`.

```sh
./export_png.sh
```

You can also pass a source path and an optional output path.

```sh
./export_png.sh e72_2025nov_circuit.drawio e72_2025nov_circuit.png
```

The script uses `drawio` from your PATH or the standard macOS app location. It handles extensionless sources and replaces an existing output after a successful export.

## Export a PNG from the app

1. Open the circuit and choose **File → Export as → PNG**.
2. Use **Zoom** to adjust the resolution or select **Transparent Background** if needed. Select **Include a copy of my diagram** if you want to reopen the PNG for editing in draw.io.
3. Click **Export** and save it as `e72_2026nov_circuit.png` in the repository. [PNG export options](https://www.drawio.com/docs/manual/export/export-to-png/)

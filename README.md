# qb-inventory (Kora compatibility shim)

Kora compatibility shim for scripts that expect `qb-inventory` item images. It serves image paths for `kora_inventory` and is **not** the qb-inventory script or an inventory implementation.

The qb path is linked to the OX shim's image folder, so both legacy image URLs serve the same files without a second QB-side image copy:

```text
nui://qb-inventory/html/images/<image>
nui://ox_inventory/web/images/<image>
```

## Requirements and installation

Requires `kora_inventory` and the `ox_inventory` image shim. Only needed when legacy scripts reference `nui://qb-inventory/...` images; the Kora installer / txAdmin recipe handles it. Manually:

1. Place this repository in your resources directory as `qb-inventory`.
2. Install the [Kora ox_inventory image shim](https://github.com/KoraFiveM/ox_inventory) as `ox_inventory` and Kora Inventory as `kora_inventory`.
3. Stop the resources before changing the folder link.
4. Create the link, passing the two resource folder paths:

   **Windows PowerShell** (no administrator prompt is needed):

   ```powershell
   .\install.ps1 -QbResourcePath 'C:\server\resources\[compat]\qb-inventory' -OxResourcePath 'C:\server\resources\[compat]\ox_inventory'
   ```

   **Linux:**

   ```bash
   chmod +x install.sh
   ./install.sh '/server/resources/[compat]/qb-inventory' '/server/resources/[compat]/ox_inventory'
   ```

   If `html/images` is already a real folder, the installer moves it to a timestamped backup before creating the link. Review that backup after installation.
5. Start Kora Inventory and both image shims. The OX shim copies the current Kora images into `ox_inventory/web/images` on its first run.
6. After that copy finishes, run `refresh` and `restart qb-inventory` (or restart the server) so the QB resource pack includes the linked files.

The qb manifest already lists `html/images/*` and `html/images/**/*`. The link is created on the server filesystem by the installer, not by FiveM Lua, so no `add_filesystem_permission` entry is needed. Keep both shims running to serve their NUI URLs.

The OX sync is one-shot. After adding or changing Kora images, restart `ox_inventory`, then refresh and restart `qb-inventory`.

## Licence

See [LICENSE](LICENSE).

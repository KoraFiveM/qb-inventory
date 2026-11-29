# Kora qb-inventory Image Compatibility

This is an image-path stub for Kora Inventory. It is **not** the qb-inventory script, holds no images in Git and runs no code.

Legacy NUI code often loads item artwork straight from:

```text
nui://qb-inventory/html/images/<image>
```

FiveM serves a `nui://` URL from the running resource with that exact folder name, so the files have to exist inside a resource called `qb-inventory`. Instead of a second copy of every image, kora_inventory fills `html/images/` with **links** to its own artwork each time it starts, and then starts this resource itself.

## Install

1. Put this repository in your resources as a folder named exactly `qb-inventory`. Any category or nesting works (`[compat]/qb-inventory`, `[inventory]/stubs/qb-inventory`, ...): the links are worked out from where FXServer finds both resources. Do not run the real qb-inventory at the same time.
2. Add this line to `server.cfg`. It must be in the config file (it is refused once the server has finished starting):

   ```cfg
   add_filesystem_permission kora_inventory write qb-inventory
   ```

   FXServer only lets a resource write into its own folder; this lets kora_inventory create the links here, and nothing else.
3. Start kora_inventory as usual. You do not need to `ensure qb-inventory`; kora_inventory starts it. An existing `ensure qb-inventory` or `ensure [compat]` line is harmless.

Requires a kora_inventory build that includes `server/compat/image_links.js`.

## What gets linked

- Each item's `image` filename (what `QBCore.Shared.Items[name].image` holds).
- `<item name>.png` for every item, for scripts that build the name by hand.

Each name points at the artwork kora_inventory's own UI shows for that item (from `kora_inventory/images/`, or the legacy set in `kora_inventory/html/images/` where `images/` has none). That may be a `.webp` file behind a `.png` name; the browser picks the decoder from the file's contents. Nothing else is linked, because FXServer sends a link's bytes to players under every name it has.

Files you put in `html/images/` yourself are never overwritten or removed. Links are symbolic links; on Windows without the symlink privilege (Developer Mode or administrator) hard links are used instead, which need both resources on the same drive.

## Restarting

- After adding or changing images in `kora_inventory/images/`, run `restart kora_inventory`. It re-links and restarts this resource.
- Do not `restart qb-inventory` or `ensure qb-inventory` from the console or txAdmin. kora_inventory `provide`s the name `qb-inventory`, so FXServer resolves the *start* half of those commands to kora_inventory and this resource stays stopped. kora_inventory logs `image_links.stub_stopped` when that happens; `restart kora_inventory` brings it back.

## Troubleshooting

- `image_links.permission_missing` in the kora_inventory log: the `add_filesystem_permission` line above is missing from `server.cfg`.
- Images still 404: check that kora_inventory logged `image_links.synced` for `qb-inventory`, and that this folder is named exactly `qb-inventory`.

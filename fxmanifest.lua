fx_version 'cerulean'
game 'gta5'

-- Image-path stub for kora_inventory. It is not qb-inventory and runs no code:
-- kora_inventory links its item artwork into html/images/ and starts this
-- resource itself, so nui://qb-inventory/html/images/<image> keeps working.
-- See README.md for the one server.cfg line it needs.
kora_inventory_image_stub 'yes'
dependency 'kora_inventory'

files {
    'html/images/**/*'
}

# Installer hook (Magisk / KernelSU / APatch): the overlay lives in system/product;
# /product is its own partition on miatoll ROMs, so expose it there too.
ln -sfn ./system/product "$MODPATH/product"

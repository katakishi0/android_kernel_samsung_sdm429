### AnyKernel3 installer for Samsung Galaxy Tab A 8.0 (2019) SM-T290
## gtowifi / LineageOS 22.2 kernel with KernelSU v0.9.5 legacy support

properties() { '
kernel.string=Lineage-Ksu for gtowifi
do.devicecheck=1
do.modules=0
do.systemless=0
do.cleanup=1
do.cleanuponabort=0
device.name1=gtowifi
device.name2=SM-T290
supported.versions=15
'; }

# The official gtowifi fstab names the non-A/B boot partition this way.
BLOCK=/dev/block/bootdevice/by-name/boot;
IS_SLOT_DEVICE=0;
RAMDISK_COMPRESSION=auto;
# The installation guide requires vbmeta with verification disabled.
# Keep any existing AVB flags unchanged; do not modify another partition.
PATCH_VBMETA_FLAG=0;

. tools/ak3-core.sh;

ui_print ""
ui_print "Lineage-Ksu: gtowifi / SM-T290"
ui_print "KernelSU v0.9.5 legacy kernel"
ui_print ""

# Preserve the Samsung/Lineage ramdisk and replace only the kernel payload.
dump_boot;
write_boot;

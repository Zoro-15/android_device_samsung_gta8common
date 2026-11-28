VBMETA_FLAGS1 := $(PRODUCT_OUT)/vbmeta.img
VBMETA_FLAGS1_SCRIPT := $(DEVICE_PATH)/prebuilts/generate_vbmeta/generate_vbmeta_flags1.sh

$(VBMETA_FLAGS1): $(VBMETA_FLAGS1_SCRIPT) $(TOP)/external/avb/avbtool.py $(TOP)/external/avb/test/data/testkey_rsa4096.pem
	ANDROID_BUILD_TOP="$(TOP)" AVB_ALGORITHM="$(BOARD_AVB_BOOT_ALGORITHM)" bash "$(VBMETA_FLAGS1_SCRIPT)" "$@"

INSTALLED_RADIOIMAGE_TARGET += $(VBMETA_FLAGS1)
droidcore: $(VBMETA_FLAGS1)


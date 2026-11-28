LOCAL_PATH := $(call my-dir)
include $(DEVICE_PATH)/prebuilts/generate_vbmeta/vbmeta_flags1.mk
$(call add-radio-file,variants/x207.zip)
$(call add-radio-file,variants/gta8_model.sh)
$(call add-radio-file,variants/gta8_fix.sh)

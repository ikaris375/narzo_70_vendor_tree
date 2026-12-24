LOCAL_PATH := $(call my-dir)

# Stock files copied from vendor_dlkm; use only with a matching kernel ABI.
PRODUCT_COPY_FILES += $(foreach f,$(shell find $(LOCAL_PATH)/proprietary/vendor_dlkm -type f),$(f):$(TARGET_COPY_OUT_VENDOR_DLKM)/$(patsubst $(LOCAL_PATH)/proprietary/vendor_dlkm/%,%,$(f)))

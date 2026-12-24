LOCAL_PATH := $(call my-dir)

# Stock vendor partition payload. Device tree should inherit this makefile.
VENDOR_BLOB_FILES := $(shell find $(LOCAL_PATH)/proprietary/vendor \( -type f -o -type l \))
VENDOR_DLKM_BLOB_FILES := $(shell find $(LOCAL_PATH)/proprietary/vendor_dlkm \( -type f -o -type l \))
PRODUCT_COPY_FILES += $(foreach f,$(VENDOR_BLOB_FILES),$(f):$(TARGET_COPY_OUT_VENDOR)/$(patsubst $(LOCAL_PATH)/proprietary/vendor/%,%,$(f)))
PRODUCT_COPY_FILES += $(foreach f,$(VENDOR_DLKM_BLOB_FILES),$(f):$(TARGET_COPY_OUT_VENDOR_DLKM)/$(patsubst $(LOCAL_PATH)/proprietary/vendor_dlkm/%,%,$(f)))

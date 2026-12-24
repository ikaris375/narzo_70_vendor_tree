LOCAL_PATH := $(call my-dir)

# RMX3869 15.0.0.940 proprietary partitions. Inherit from device/realme/RMX3869.
VENDOR_BLOB_FILES := $(shell find $(LOCAL_PATH)/proprietary/vendor \( -type f -o -type l \))
VENDOR_DLKM_BLOB_FILES := $(shell find $(LOCAL_PATH)/proprietary/vendor_dlkm \( -type f -o -type l \))
ODM_BLOB_FILES := $(shell find $(LOCAL_PATH)/proprietary/odm \( -type f -o -type l \))
ODM_DLKM_BLOB_FILES := $(shell find $(LOCAL_PATH)/proprietary/odm_dlkm \( -type f -o -type l \))
SYSTEM_DLKM_BLOB_FILES := $(shell find $(LOCAL_PATH)/proprietary/system_dlkm \( -type f -o -type l \))
PRODUCT_COPY_FILES += $(foreach f,$(VENDOR_BLOB_FILES),$(f):$(TARGET_COPY_OUT_VENDOR)/$(patsubst $(LOCAL_PATH)/proprietary/vendor/%,%,$(f)))
PRODUCT_COPY_FILES += $(foreach f,$(VENDOR_DLKM_BLOB_FILES),$(f):$(TARGET_COPY_OUT_VENDOR_DLKM)/$(patsubst $(LOCAL_PATH)/proprietary/vendor_dlkm/%,%,$(f)))
PRODUCT_COPY_FILES += $(foreach f,$(ODM_BLOB_FILES),$(f):$(TARGET_COPY_OUT_ODM)/$(patsubst $(LOCAL_PATH)/proprietary/odm/%,%,$(f)))
PRODUCT_COPY_FILES += $(foreach f,$(ODM_DLKM_BLOB_FILES),$(f):$(TARGET_COPY_OUT_ODM_DLKM)/$(patsubst $(LOCAL_PATH)/proprietary/odm_dlkm/%,%,$(f)))
PRODUCT_COPY_FILES += $(foreach f,$(SYSTEM_DLKM_BLOB_FILES),$(f):$(TARGET_COPY_OUT_SYSTEM_DLKM)/$(patsubst $(LOCAL_PATH)/proprietary/system_dlkm/%,%,$(f)))

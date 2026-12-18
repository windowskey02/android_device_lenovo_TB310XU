LOCAL_PATH := $(call my-dir)

ifeq ($(TARGET_DEVICE),TB310XU)
include $(call all-subdir-makefiles,$(LOCAL_PATH))
endif

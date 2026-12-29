#
# SPDX-FileCopyrightText: The LineageOS Project
# SPDX-License-Identifier: Apache-2.0
#

AUDIO_FEATURE_ENABLED_DS2_DOLBY_DAP := true

BOARD_VENDOR_SEPOLICY_DIRS += vendor/xiaomi/warm-dolby/sepolicy/vendor

DEVICE_FRAMEWORK_COMPATIBILITY_MATRIX_FILE += \
    vendor/xiaomi/warm-dolby/dolby_framework_matrix.xml

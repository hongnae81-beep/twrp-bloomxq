# Inherit from those products. Most specific first.
$(call inherit-product, $(SRC_TARGET_DIR)/product/core_64_bit.mk)
$(call inherit-product, $(SRC_TARGET_DIR)/product/aosp_base.mk)

# Inherit some common TWRP stuff.
$(call inherit-product, vendor/twrp/config/common.mk)

PRODUCT_DEVICE := bloomxq
PRODUCT_NAME := twrp_bloomxq
PRODUCT_BRAND := samsung
PRODUCT_MODEL := SM-F707N
PRODUCT_MANUFACTURER := samsung

PRODUCT_GMS_CLIENTID_BASE := android-samsung

PRODUCT_BUILD_PROP_OVERRIDES += \
    PRIVATE_BUILD_DESC="bloomxqksx-user 11 RP1A.200720.012 F707NKSS5KXH1 release-keys"

BUILD_FINGERPRINT := samsung/bloomxqksx/bloomxq:11/RP1A.200720.012/F707NKSS5KXH1:user/release-keys

# SPDX-License-Identifier: GPL-3.0-only
# Kaeru apps (Glyph Matrix, Privacy Audit), Glyph HAL, face unlock,
# and Lineage /e/OS Charging Control.

PRODUCT_PACKAGES += \
    KaeruGlyph \
    KaeruPrivacyAudit \
    vendor.nukisystems.nanoglyph-V1-ndk \
    vendor.nukisystems.nanoglyph.matrix-service

PRODUCT_COPY_FILES += \
    device/nothing/FroggerPro/configs/permissions/default-permissions_org.froggerpro.glyph.xml:$(TARGET_COPY_OUT_SYSTEM_EXT)/etc/default-permissions/default-permissions_org.froggerpro.glyph.xml

PRODUCT_PACKAGES += \
    libstfaceunlockppl \
    android.hardware.biometrics.face-service.noth

PRODUCT_COPY_FILES += \
    device/nothing/FroggerPro/prebuilts/kaeru/face/license.lic:$(TARGET_COPY_OUT_VENDOR)/etc/license.lic

# Lineage /e/OS Charging Control (Settings -> Battery -> Charging control) via Nothing's
# /proc/charger/usb_charger_en toggle node in qti_battery_charger.c.
$(call soong_config_set,lineage_health,charging_control_charging_path,/proc/charger/usb_charger_en)
$(call soong_config_set,lineage_health,charging_control_charging_enabled,1)
$(call soong_config_set,lineage_health,charging_control_charging_disabled,0)
$(call soong_config_set_bool,lineage_health,charging_control_supports_toggle,true)
$(call soong_config_set_bool,lineage_health,charging_control_supports_bypass,true)

PRODUCT_PACKAGES += \
    vendor.lineage.health-service.default

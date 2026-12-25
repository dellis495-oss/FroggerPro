// SPDX-License-Identifier: GPL-3.0-only
package com.nothing;

/**
 * Minimal stand-in for Nothing OS's feature-flag helper so prebuilt qcrilmsgtunnel
 * takes its standard AOSP path without throwing NoClassDefFoundError.
 */
public final class NtFeaturesUtils {
    private NtFeaturesUtils() {}

    public static boolean isSupport(int... featureIds) {
        return false;
    }
}

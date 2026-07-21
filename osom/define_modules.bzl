# SPDX-License-Identifier: GPL-2.0-or-later

load("//build/kernel/kleaf:kernel.bzl", "ddk_module")

def define_modules(target, variant):
    tv = "{}_{}".format(target, variant)
    kernel_build = "//vendor/osom/ingot-kernel:{}".format(tv)
    deps = ["//vendor/osom/ingot-kernel:all_headers"]

    ddk_module(
        name = "{}_focaltech_ft3519".format(tv),
        srcs = [
            "drivers/input/touchscreen/focaltech_ft3519/focaltech_core.c",
            "drivers/input/touchscreen/focaltech_ft3519/focaltech_esdcheck.c",
            "drivers/input/touchscreen/focaltech_ft3519/focaltech_ex_fun.c",
            "drivers/input/touchscreen/focaltech_ft3519/focaltech_ex_mode.c",
            "drivers/input/touchscreen/focaltech_ft3519/focaltech_flash.c",
            "drivers/input/touchscreen/focaltech_ft3519/focaltech_flash/focaltech_upgrade_ft3519.c",
            "drivers/input/touchscreen/focaltech_ft3519/focaltech_gesture.c",
            "drivers/input/touchscreen/focaltech_ft3519/focaltech_i2c.c",
            "drivers/input/touchscreen/focaltech_ft3519/focaltech_point_report_check.c",
        ],
        hdrs = [
            "drivers/input/touchscreen/focaltech_ft3519/focaltech_common.h",
            "drivers/input/touchscreen/focaltech_ft3519/focaltech_config.h",
            "drivers/input/touchscreen/focaltech_ft3519/focaltech_core.h",
            "drivers/input/touchscreen/focaltech_ft3519/focaltech_flash.h",
        ],
        textual_hdrs = [
            "drivers/input/touchscreen/focaltech_ft3519/include/firmware/FT3519_app.i",
            "drivers/input/touchscreen/focaltech_ft3519/include/firmware/fw_sample.i",
            "drivers/input/touchscreen/focaltech_ft3519/include/pramboot/FT5452i_Pramboot_v4.1_20210427.i",
        ],
        includes = ["drivers/input/touchscreen/focaltech_ft3519"],
        out = "focaltech_fts.ko",
        kernel_build = kernel_build,
        deps = deps,
    )

    ddk_module(
        name = "{}_st21nfc".format(tv),
        srcs = [
            "drivers/nfc/st21nfc/st21nfc.c",
        ],
        hdrs = [
            "drivers/nfc/st21nfc/st21nfc.h",
        ],
        includes = ["drivers/nfc/st21nfc"],
        out = "st21nfc.ko",
        kernel_build = kernel_build,
        deps = deps,
    )

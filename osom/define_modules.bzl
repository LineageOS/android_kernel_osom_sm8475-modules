# SPDX-License-Identifier: GPL-2.0-or-later

load("//build/kernel/kleaf:kernel.bzl", "ddk_module")

def define_modules(target, variant):
    tv = "{}_{}".format(target, variant)
    kernel_build = "//vendor/osom/ingot-kernel:{}".format(tv)
    deps = ["//vendor/osom/ingot-kernel:all_headers"]

    ddk_module(
        name = "{}_bf_fp".format(tv),
        srcs = [
            "drivers/input/fingerprint/bf_fp/bf_fp_platform.c",
            "drivers/input/fingerprint/bf_fp/bf_fp_spi.c",
        ],
        hdrs = [
            "drivers/input/fingerprint/bf_fp/bf_fp_platform.h",
        ],
        local_defines = [
            "COMPATIBLE_IN_HAL",
            "PLATFORM_QCOM",
        ],
        includes = ["drivers/input/fingerprint/bf_fp"],
        out = "bf_fp.ko",
        kernel_build = kernel_build,
        deps = deps,
    )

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

    ddk_module(
        name = "{}_st54spi".format(tv),
        srcs = [
            "drivers/nfc/st21nfc/ese/st54spi.c",
        ],
        hdrs = [
            "drivers/nfc/st21nfc/st21nfc.h",
        ],
        includes = ["drivers/nfc/st21nfc"],
        out = "st54spi.ko",
        kernel_build = kernel_build,
        deps = deps,
    )

    uwb = "drivers/uwb/dw3000"
    mcps = uwb + "/net/mcps802154"
    dw3000 = uwb + "/drivers/net/ieee802154"

    uwb_hdrs = native.glob([
        uwb + "/include/net/*.h",
        mcps + "/*.h",
        dw3000 + "/*.h",
    ])
    uwb_includes = [uwb, uwb + "/include"]
    uwb_deps = deps + [":{}_mcps802154".format(tv)]

    ddk_module(
        name = "{}_mcps802154".format(tv),
        srcs = [mcps + "/" + f for f in [
            "ca.c",
            "default_region.c",
            "endless_scheduler.c",
            "fproc.c",
            "fproc_broken.c",
            "fproc_idle.c",
            "fproc_multi.c",
            "fproc_nothing.c",
            "fproc_rx.c",
            "fproc_stopped.c",
            "fproc_tx.c",
            "fproc_vendor.c",
            "frame.c",
            "idle_region.c",
            "ie.c",
            "mcps_main.c",
            "mcps_skb_frag.c",
            "nl.c",
            "on_demand_scheduler.c",
            "ops.c",
            "regions.c",
            "schedule.c",
            "schedulers.c",
            "trace.c",
        ]],
        hdrs = uwb_hdrs,
        includes = uwb_includes + [mcps],
        out = "mcps802154.ko",
        kernel_build = kernel_build,
        deps = deps,
    )

    ddk_module(
        name = "{}_mcps802154_region_fira".format(tv),
        srcs = [mcps + "/" + f for f in [
            "fira_access.c",
            "fira_crypto.c",
            "fira_frame.c",
            "fira_region.c",
            "fira_region_call.c",
            "fira_round_hopping_crypto.c",
            "fira_round_hopping_sequence.c",
            "fira_session.c",
            "fira_session_fsm.c",
            "fira_session_fsm_active.c",
            "fira_session_fsm_idle.c",
            "fira_session_fsm_init.c",
            "fira_sts.c",
            "fira_trace.c",
            "mcps_crypto.c",
        ]],
        hdrs = uwb_hdrs,
        includes = uwb_includes + [mcps],
        out = "mcps802154_region_fira.ko",
        kernel_build = kernel_build,
        deps = uwb_deps,
    )

    ddk_module(
        name = "{}_mcps802154_region_nfcc_coex".format(tv),
        srcs = [mcps + "/" + f for f in [
            "nfcc_coex_access.c",
            "nfcc_coex_region.c",
            "nfcc_coex_region_call.c",
            "nfcc_coex_session.c",
            "nfcc_coex_trace.c",
        ]],
        hdrs = uwb_hdrs,
        includes = uwb_includes + [mcps],
        out = "mcps802154_region_nfcc_coex.ko",
        kernel_build = kernel_build,
        deps = uwb_deps,
    )

    ddk_module(
        name = "{}_mcps802154_region_pctt".format(tv),
        srcs = [mcps + "/" + f for f in [
            "pctt_access.c",
            "pctt_region.c",
            "pctt_region_call.c",
            "pctt_session.c",
            "pctt_trace.c",
        ]],
        hdrs = uwb_hdrs,
        includes = uwb_includes + [mcps],
        out = "mcps802154_region_pctt.ko",
        kernel_build = kernel_build,
        deps = uwb_deps,
    )

    ddk_module(
        name = "{}_dw3000".format(tv),
        srcs = [dw3000 + "/" + f for f in [
            "dw3000_calib.c",
            "dw3000_chip_c0.c",
            "dw3000_chip_d0.c",
            "dw3000_chip_e0.c",
            "dw3000_core.c",
            "dw3000_debugfs.c",
            "dw3000_mcps.c",
            "dw3000_nfcc_coex_buffer.c",
            "dw3000_nfcc_coex_core.c",
            "dw3000_nfcc_coex_mcps.c",
            "dw3000_nfcc_coex_msg.c",
            "dw3000_pctt_mcps.c",
            "dw3000_spi.c",
            "dw3000_stm.c",
            "dw3000_trc.c",
            "dw3000_txpower_adjustment.c",
        ]],
        hdrs = uwb_hdrs,
        includes = uwb_includes + [dw3000],
        out = "dw3000.ko",
        kernel_build = kernel_build,
        deps = uwb_deps,
    )

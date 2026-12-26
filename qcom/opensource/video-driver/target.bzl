load(":video_modules.bzl", "video_driver_modules")
load(":video_driver_build.bzl", "define_target_variant_modules")
load(":target_variants.bzl", "get_all_la_variants", "get_all_le_variants")

# Each target needs its platform and VPU variant, or the driver fails to probe.
target_config_options = {
    # keep sorted
    "monaco": ["CONFIG_MSM_VIDC_MONACO", "CONFIG_MSM_VIDC_AR50LT"],
    "parrot": ["CONFIG_MSM_VIDC_PARROT", "CONFIG_MSM_VIDC_IRIS2"],
    "vienna": ["CONFIG_MSM_VIDC_VIENNA", "CONFIG_MSM_VIDC_AR50LT"],
    "waipio": ["CONFIG_MSM_VIDC_WAIPIO", "CONFIG_MSM_VIDC_IRIS2"],
}

def define_target_modules():
    for (t, v) in get_all_la_variants() + get_all_le_variants():
        define_target_variant_modules(
            target = t,
            variant = v,
            registry = video_driver_modules,
            modules = [
                "msm_video",
            ],
            config_options = target_config_options.get(t, []),
        )

apply_common_hyprland_patches() {
    sed -i '/lua5\.5/!s/lua55/lua/g' CMakeLists.txt

    if grep -Fxq 'set(LIBINPUT_MINIMUM_VERSION 1.33)' CMakeLists.txt \
        && pkg-config --exists 'libinput >= 1.29' 'libinput < 1.33'; then
        # Revert the tap-and-drag finger limit, which requires the libinput 1.33 API.
        # https://github.com/hyprwm/Hyprland/commit/5e2143268398081cdd8f58f135f171b109afad65
        git apply --reverse "${PATCH_ROOT}/common/hyprland-tap-drag-libinput.patch"
    fi
}

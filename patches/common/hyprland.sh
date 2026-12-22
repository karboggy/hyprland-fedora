apply_common_hyprland_patches() {
    sed -i '/lua5\.5/!s/lua55/lua/g' CMakeLists.txt
}

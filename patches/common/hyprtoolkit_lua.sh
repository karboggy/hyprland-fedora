apply_common_hyprtoolkit_lua_patches() {
    local lua_module=lua5.5
    if pkg-config --exists 'lua >= 5.5' 'lua < 5.6'; then
        lua_module=lua
    fi

    # Use the same versioned pkg-config dependency for CMake and the installed .pc file.
    # Fedora 43's CMake predates Lua 5.5 support in FindLua.
    sed -i \
        -e 's/^cmake_minimum_required(VERSION 4\.3)$/cmake_minimum_required(VERSION 3.31)/' \
        -e "s/^find_package(Lua 5\.5 EXACT REQUIRED)$/pkg_check_modules(LUA REQUIRED IMPORTED_TARGET ${lua_module}>=5.5)/" \
        -e 's/${LUA_INCLUDE_DIR}/${LUA_INCLUDE_DIRS}/g' \
        -e 's/${LUA_LIBRARIES}/PkgConfig::LUA/g' \
        CMakeLists.txt
    sed -i "s/^Requires: hyprtoolkit, lua5\.5$/Requires: hyprtoolkit, ${lua_module} >= 5.5/" \
        hyprtoolkit-lua.pc.in
}

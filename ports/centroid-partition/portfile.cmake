vcpkg_from_github(
    OUT_SOURCE_PATH SOURCE_PATH
    REPO ybubnov/centroid_partition
    REF "v${VERSION}"
    SHA512 30658575ac3dc89ee9a22630a9acb0b3dc53ab202e6551c5a7e2712316d353fa117087a8468adb9be947e98438f9ea11e241cc6ee0c42522c33b7397979c14b9
    HEAD_REF main
)

vcpkg_cmake_configure(
    SOURCE_PATH "${SOURCE_PATH}"
    OPTIONS
        -DCENTROID_PARTITION_BUILD_TESTS=OFF
        -DCENTROID_PARTITION_BUILD_PYTHON=OFF
)

vcpkg_cmake_install()
vcpkg_copy_pdbs()
vcpkg_cmake_config_fixup(PACKAGE_NAME centroid_partition)

file(REMOVE_RECURSE "${CURRENT_PACKAGES_DIR}/debug/include" "${CURRENT_PACKAGES_DIR}/debug/share")

vcpkg_install_copyright(FILE_LIST "${SOURCE_PATH}/LICENSE")

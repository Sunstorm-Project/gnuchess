PKG_CODE="SSTgchss"
VERSION="6.3.0"
URL="https://ftpmirror.gnu.org/gnu/chess/gnuchess-6.3.0.tar.gz"
SHA256=""

build_gnuchess() {
    banner "Building: gnuchess ${VERSION}"
    local staging_destination="${STAGING}/gnuchess"
    rm -rf "$staging_destination" "${WORK}/gnuchess-${VERSION}"

    download "${URL}" "${SOURCES}/gnuchess-${VERSION}.tar.gz"
    verify_sha256 "${SOURCES}/gnuchess-${VERSION}.tar.gz" "${SHA256}"
    cd "$WORK" && tar xf "${SOURCES}/gnuchess-${VERSION}.tar.gz"

    # malloc(0)/realloc(0) =yes come from sst-config.cache (Solaris 7's
    # libc returns non-NULL for zero-byte requests, matching glibc).
    std_cross_build gnuchess "${WORK}/gnuchess-${VERSION}" "$staging_destination"

    pkg_staging "${PKG_CODE}" "${VERSION}" "${staging_destination}" "${PACKAGES_DIR}/gnuchess"
}

PKG_CODE="SSTgchss"
VERSION="6.3.0"
URL="https://ftpmirror.gnu.org/gnu/chess/gnuchess-6.3.0.tar.gz"
SHA256="0b37bec2098c2ad695b7443e5d7944dc6dc8284f8d01fcc30bdb94dd033ca23a"

build_gnuchess() {
    banner "Building: gnuchess ${VERSION}"
    local staging_destination="${STAGING}/gnuchess"
    rm -rf "$staging_destination" "${WORK}/gnuchess-${VERSION}"

    download "${URL}" "${SOURCES}/gnuchess-${VERSION}.tar.gz"
    verify_sha256 "${SOURCES}/gnuchess-${VERSION}.tar.gz" "${SHA256}"
    cd "$WORK" && tar xf "${SOURCES}/gnuchess-${VERSION}.tar.gz"
    patch -d "${WORK}/gnuchess-${VERSION}" -p1 < "${PACKAGES_DIR}/gnuchess/optional-config.patch" || return 1

    # malloc(0)/realloc(0) =yes come from sst-config.cache (Solaris 7's
    # libc returns non-NULL for zero-byte requests, matching glibc).
    # Solaris 7 keeps the real thread implementation in libpthread.
    std_cross_build gnuchess "${WORK}/gnuchess-${VERSION}" "$staging_destination" \
        PTHREAD_LIBS="-lpthread" LIBS="${COMMON_LIBS} -lpthread"

    pkg_staging "${PKG_CODE}" "${VERSION}" "${staging_destination}" "${PACKAGES_DIR}/gnuchess"
}

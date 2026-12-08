PKG_CODE="SSTboost"
VERSION="1.90.0"
URL="https://archives.boost.io/release/1.90.0/source/boost_1_90_0.tar.gz"
SHA256="5e93d582aff26868d581a52ae78c7d8edf3f3064742c6e77901a1f18a437eea9"

build_boost() {
    banner "Building: boost ${VERSION} (headers only)"
    local staging_destination="${STAGING}/boost"
    local boost_underscore_version
    boost_underscore_version="$(echo "${VERSION}" | tr '.' '_')"
    rm -rf "$staging_destination" "${WORK}/boost_${boost_underscore_version}"

    download "${URL}" "${SOURCES}/boost_${boost_underscore_version}.tar.gz"
    verify_sha256 "${SOURCES}/boost_${boost_underscore_version}.tar.gz" "${SHA256}"
    cd "$WORK" && tar xf "${SOURCES}/boost_${boost_underscore_version}.tar.gz"

    # Mudlet only uses Boost headers (Boost::boost target), no compiled libs needed.
    # Just install the header tree.
    log "  Installing Boost headers to staging..."
    mkdir -p "${staging_destination}${PREFIX}/include"
    cp -r "${WORK}/boost_${boost_underscore_version}/boost" \
        "${staging_destination}${PREFIX}/include/"

    # Stage for downstream
    cp -r "${staging_destination}${PREFIX}/include/boost" "${SYSROOT}${PREFIX}/include/" 2>/dev/null || true

    pkg_staging "${PKG_CODE}" "${VERSION}" "${staging_destination}" "${PACKAGES_DIR}/boost"
}

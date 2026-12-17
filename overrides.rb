# CMake 4 rejects cmake_minimum_required(VERSION < 3.5), which several packages still use
# (e.g. planning/sbpl, base/logging, base/numeric, slam/maps). Add new releases with CMake >= 4.
only_on ['ubuntu', '26.04'] do
    Autobuild::CMake.define 'CMAKE_POLICY_VERSION_MINIMUM', '3.5'
end

# Ubuntu 18.04/20.04: libfcl-dev is FCL 0.5, so FCL is built from source there as external/fcl
# (see fcl in ric.osdeps). envire/fcl (only needed by envire/envire_fcl) resolves to it as well,
# so FCL is built only once.
only_on ['ubuntu', '18.04'], ['ubuntu', '20.04'] do
    Autoproj.add_osdeps_overrides 'envire/fcl', package: 'external/fcl'
end

# CMake 4 rejects cmake_minimum_required(VERSION < 3.5), which several packages still use
# (e.g. planning/sbpl, base/logging, base/numeric, slam/maps). Add new releases with CMake >= 4.
only_on ['ubuntu', '26.04'] do
    Autobuild::CMake.define 'CMAKE_POLICY_VERSION_MINIMUM', '3.5'
end

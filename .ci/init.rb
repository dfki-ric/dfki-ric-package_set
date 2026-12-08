# Appended to the workspace's autoproj/init.rb by the CI (optional when reproducing it locally)

# ccache for all CMake packages
Autobuild::CMake.define 'CMAKE_C_COMPILER_LAUNCHER', 'ccache'
Autobuild::CMake.define 'CMAKE_CXX_COMPILER_LAUNCHER', 'ccache'
# Complete compiler command lines in the build logs (logs artifact)
Autobuild::CMake.define 'CMAKE_VERBOSE_MAKEFILE', 'ON'

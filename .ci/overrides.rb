# Copied to the workspace's autoproj/overrides.d by the CI, so it is loaded after the package
# sets' overrides.rb. Build all CMake packages (orogen ones included) as Release, as most
# workspaces do. Otherwise rock.core derives the build type from the manifest tags (Debug
# unless "stable" or "needs_opt"); it keeps a CMAKE_BUILD_TYPE that is already defined.
Autobuild::Package.each do |_name, pkg|
    pkg.define 'CMAKE_BUILD_TYPE', 'Release' if pkg.kind_of?(Autobuild::CMake)
end

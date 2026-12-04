# SPDX-FileCopyrightText: 2026 Phosphor Works Team
# SPDX-License-Identifier: LGPL-2.1-or-later
#
# The sources that the storybook uses and that are not in this repository: one commit of
# phosphor-components, one of phosphor-libs and one of phosphor-shell-libs. Each is pinned to its
# archive by commit, URL and SHA-256. This file is the only location of a pin.
#
# phosphor-components has Phosphor.Design and Phosphor.Style, the two modules that the stories show.
# The storybook loads their QML files from that tree and builds nothing of it. The build compiles
# the other two only when PHOSPHOR_DESIGN_WITH_PHOSPHOR is on, for the stories of the components
# that they ship.
#
# CPM.cmake downloads each archive one time into CPM_SOURCE_CACHE. The default is .cache/cpm at the
# root of this repository, and each build directory uses it. A configure needs no network after the
# first download.
#
# To use a local checkout in place of a pin, set -DCPM_phosphor-components_SOURCE=<dir>,
# -DCPM_phosphor-libs_SOURCE=<dir> or -DCPM_phosphor-shell-libs_SOURCE=<dir>. The `components`
# preset sets the first variable to the checkout next to this repository, and the `local` preset
# sets the three.
#
# The storybook is a development tool and has no package. Thus this file has no mode for a build
# from archives that a packager supplies.
#
# To move a pin, change its VERSION, its URL and its SHA256 together. Get the hash from a download
# that you checked. The phosphor-libs commit and the phosphor-shell-libs commit must agree:
# phosphor-shell-libs builds against the phosphor-libs commit in its
# cmake/PhosphorShellLibsDependencies.cmake. Use that commit here. The phosphor-components pin is
# free of the two, because the storybook only reads QML files from that tree.

include_guard(GLOBAL)

set(PHOSPHOR_DESIGN_DEPS phosphor-components phosphor-libs phosphor-shell-libs)

set(PHOSPHOR_DESIGN_DEP_phosphor-components_VERSION "5b3fc8065babf01909cbcdd31f78e8b3096eda24")
set(PHOSPHOR_DESIGN_DEP_phosphor-components_URL "https://github.com/phosphor-works/phosphor-components/archive/5b3fc8065babf01909cbcdd31f78e8b3096eda24.tar.gz")
set(PHOSPHOR_DESIGN_DEP_phosphor-components_SHA256 "837a6306ca952d81de920f237c42a42d6a75327503b556a9ebed5f5ca3432a5b")

set(PHOSPHOR_DESIGN_DEP_phosphor-libs_VERSION "f07072a3f69096e65a25b95b7b69d52ccc88e1fe")
set(PHOSPHOR_DESIGN_DEP_phosphor-libs_URL "https://github.com/phosphor-works/phosphor-libs/archive/f07072a3f69096e65a25b95b7b69d52ccc88e1fe.tar.gz")
set(PHOSPHOR_DESIGN_DEP_phosphor-libs_SHA256 "77c9c6ab07f4dc2e2af5e115ce4b8c0808bb3900a2a39e798fabc9b08550bae9")

set(PHOSPHOR_DESIGN_DEP_phosphor-shell-libs_VERSION "5986aa090673f508d8d720b710f154ab98d01240")
set(PHOSPHOR_DESIGN_DEP_phosphor-shell-libs_URL "https://github.com/phosphor-works/phosphor-shell-libs/archive/5986aa090673f508d8d720b710f154ab98d01240.tar.gz")
set(PHOSPHOR_DESIGN_DEP_phosphor-shell-libs_SHA256 "b6b96f58092c5f3ccc3c427ee87e68b227346065060ec29dea315e9d4fc449f2")

# CPM.cmake, the same release that phosphor-libs pins. Thus the module of phosphor-libs uses this
# copy.
set(PHOSPHOR_DESIGN_CPM_VERSION "0.43.2")
set(PHOSPHOR_DESIGN_CPM_SHA256 "49a3bef91ceb65bb66d57255e12d1ffd22abc2f6408fa9fe4534c544a2f232aa")

get_filename_component(_PHOSPHOR_DESIGN_DEPS_ROOT "${CMAKE_CURRENT_LIST_DIR}/.." ABSOLUTE)

# CPM keeps a part of its state in variables of the scope that includes it. Thus this file loads
# CPM here, at the scope that includes this file, and not in a function.
if(NOT COMMAND CPMAddPackage)
    if(NOT DEFINED CPM_SOURCE_CACHE AND NOT DEFINED ENV{CPM_SOURCE_CACHE})
        set(CPM_SOURCE_CACHE "${_PHOSPHOR_DESIGN_DEPS_ROOT}/.cache/cpm" CACHE PATH
            "Where CPM.cmake keeps the packages that it downloads. Each build directory uses it")
    endif()
    if(DEFINED CPM_SOURCE_CACHE)
        set(_design_cpm_file "${CPM_SOURCE_CACHE}/cpm/CPM_${PHOSPHOR_DESIGN_CPM_VERSION}.cmake")
    else()
        set(_design_cpm_file "$ENV{CPM_SOURCE_CACHE}/cpm/CPM_${PHOSPHOR_DESIGN_CPM_VERSION}.cmake")
    endif()
    # Each configure checks the hash, so a damaged copy in the cache does not stay.
    set(_design_cpm_have "")
    if(EXISTS "${_design_cpm_file}")
        file(SHA256 "${_design_cpm_file}" _design_cpm_have)
    endif()
    if(NOT _design_cpm_have STREQUAL PHOSPHOR_DESIGN_CPM_SHA256)
        file(DOWNLOAD
             "https://github.com/cpm-cmake/CPM.cmake/releases/download/v${PHOSPHOR_DESIGN_CPM_VERSION}/CPM.cmake"
             "${_design_cpm_file}"
             EXPECTED_HASH SHA256=${PHOSPHOR_DESIGN_CPM_SHA256}
             STATUS _design_cpm_status)
        list(GET _design_cpm_status 0 _design_cpm_code)
        if(NOT _design_cpm_code EQUAL 0)
            file(REMOVE "${_design_cpm_file}")
            message(FATAL_ERROR
                "Could not download CPM.cmake ${PHOSPHOR_DESIGN_CPM_VERSION}: ${_design_cpm_status}.")
        endif()
    endif()
    include("${_design_cpm_file}")
endif()

# design_fetch_dependency(<name>)
#
# Gets the pinned archive <name> and sets <name>_SOURCE_DIR in the scope of the caller. The caller
# selects what to build from that tree.
function(design_fetch_dependency name)
    if(NOT name IN_LIST PHOSPHOR_DESIGN_DEPS)
        message(FATAL_ERROR "design_fetch_dependency: ${CMAKE_CURRENT_FUNCTION_LIST_FILE} has no pin for '${name}'")
    endif()
    # Use the pinned archive and not an installed package. An installed package gives no source
    # tree, and it is not the pinned code.
    set(CPM_USE_LOCAL_PACKAGES OFF)
    set(CPM_LOCAL_PACKAGES_ONLY OFF)
    CPMAddPackage(NAME ${name} VERSION "${PHOSPHOR_DESIGN_DEP_${name}_VERSION}"
                  URL "${PHOSPHOR_DESIGN_DEP_${name}_URL}"
                  URL_HASH SHA256=${PHOSPHOR_DESIGN_DEP_${name}_SHA256}
                  DOWNLOAD_ONLY YES)
    if(NOT IS_DIRECTORY "${${name}_SOURCE_DIR}/libs")
        message(FATAL_ERROR
            "CPM gave no ${name} tree (${name}_SOURCE_DIR is '${${name}_SOURCE_DIR}'). "
            "Check CPM_${name}_SOURCE and CPM_SOURCE_CACHE.")
    endif()
    set(${name}_SOURCE_DIR "${${name}_SOURCE_DIR}" PARENT_SCOPE)
endfunction()

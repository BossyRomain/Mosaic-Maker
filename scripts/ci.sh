#!/bin/sh

error()
{
    echo -e "\e[31m===================================================\e[0m"
    echo -e "\e[31m$1\e[0m"
    echo -e "\e[31m===================================================\e[0m"
}

info()
{
    echo -e "==================================================="
    echo -e $1
    echo -e "==================================================="
}

files=$(find app/ tests/ -type f \( -name "*.cpp" -o -name "*.h" \))

info "Format code"

clang-format-22 -Werror -i --style=file $files

if [ $? -ne 0 ]; then
    error "Failed to format code"
    exit 1
fi

info "Run static code analysis"

cppcheck --enable=all --error-exitcode=1 --language=c++ \
         --library=opencv2 --library=qt --library=googletest \
         --suppress=missingInclude --suppress=missingIncludeSystem \
         --suppress=unusedStructMember --suppress=unusedFunction \
         --suppress=unmatchedSuppression --std=c++17  $files

if [ $? -ne 0 ]; then
    error "Static code analysis failed"
    exit 1
fi

info "Build and run tests"

cmake -S . -B build-ci $@
cmake --build build-ci --target mosaic-maker-tests --parallel $(nproc)
QT_QPA_PLATFORM=offscreen ./build-ci/tests/mosaic-maker-tests

if [ $? -ne 0 ]; then
    error "Failed to build and run tests"
    rm -rf build-ci
    exit 1
fi

rm -rf build-ci

echo -e "\e[32m===================================================\e[0m"
echo -e "\e[32mCode ready for CI\e[0m"
echo -e "\e[32m===================================================\e[0m"


_list:
    just --list

clean:
    # clean
    rm -rf build

[macos]
build:
    # requires: brew install cmake ninja qt openssl
    cmake -S . -B build -G Ninja \
      -DSKIP_BUILD_TESTS=ON \
      -DCMAKE_BUILD_TYPE=Debug \
      -DCMAKE_OSX_ARCHITECTURES=arm64 \
      -DCMAKE_PREFIX_PATH="$(brew --prefix qt);$(brew --prefix openssl)"
    cmake --build build --target Deskflow deskflow-core

[macos]
install:
    cp -v -R build/bin/Deskflow.app ~/Applications/

[linux]
build:
    # -S = path to source
    # -G = build generator name
    cmake -S . --build build -G Ninja -DCMAKE_BUILD_TYPE=Release
    cmake --build build --target package -j12
    cmake --build build --target package -j12
    sudo dpkg -i build/deskflow-1.26.0.1-ubuntu-resolute-x86_64.deb

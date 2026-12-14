# Installieren der lib

Ab Unbunt 26.10:
```sh
sudo apt install libwebgpu-dawn-dev libglfw3-dev
```

Direkt ab git zum selbst bauen:
https://dawn.googlesource.com/dawn.git/+/0da52f2/README.md

```sh
git clone https://dawn.googlesource.com/dawn dawn 
# oder
git clone https://github.com/google/dawn

cd dawn
python3 tools/fetch_dawn_dependencies.py
mkdir build
cd build
cmake .. -DCMAKE_BUILD_TYPE=Release -DDAWN_ENABLE_INSTALL=ON -DBUILD_SHARED_LIBS=OFF -DDAWN_BUILD_MONOLITHIC_LIBRARY=SHARED -DDAWN_ENABLE_ASSERTS=OFF -DCMAKE_CXX_FLAGS_RELEASE="-O3 -DNDEBUG" -DCMAKE_C_FLAGS_RELEASE="-O3 -DNDEBUG"

make -j20
sudo make install
sudo ldconfig
```

Windows DLL:
https://github.com/mmozeiko/build-dawn/releases

# WebGPU Extensions
https://github.com/eliemichel/glfw3webgpu
https://github.com/eliemichel/sdl3webgpu



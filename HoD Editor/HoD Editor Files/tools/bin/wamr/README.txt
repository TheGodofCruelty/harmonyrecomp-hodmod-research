The compiled WebAssembly tier (the Mod Loader runs these at each Start; hodlib/aotcache.py):
  hodwasmprep.exe  the HoD proxy's own WASM check and gas pass (this project's code, GPLv3)
  wamrc.exe        WAMR 2.4.6's AOT compiler (github.com/wasm-micro-runtime/wasm-micro-runtime), built with
                   LLVM 20.1.8: Apache License v2.0 with LLVM Exceptions (WAMR-LICENSE.txt, LLVM-LICENSE.txt)
                   and parts of zydis (MIT: zydis-LICENSE.txt), zycore (MIT: zycore-LICENSE.txt)
The HoD proxy (bin/hodproxy/dxgi.dll) contains WAMR 2.4.6's AOT runtime (same license, WAMR-LICENSE.txt).
Deleting this folder only turns the compiled tier off: WebAssembly mods then run on wasm3, as before.

:: Let R determine build target
set CARGO_BUILD_TARGET=
:: Build scripts target MSVC: let rustc find Visual Studio's link.exe itself
set CARGO_TARGET_X86_64_PC_WINDOWS_MSVC_LINKER=
:: C code inside the crates must use MinGW, like the rest of the package
set CC_x86_64_pc_windows_gnu=x86_64-w64-mingw32-gcc.exe

"%R%" CMD INSTALL --build . %R_ARGS%
IF %ERRORLEVEL% NEQ 0 exit /B 1

REM Bundle third party licenses from statically linked crates
pushd src/rust
cargo-bundle-licenses --format yaml --output "%SRC_DIR%\THIRDPARTY.yml"
popd

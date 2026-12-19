LLVM_MINGW_PATH := $$HOME/opt/llvm-mingw-20261020-ucrt-ubuntu-22.04-x86_64

all: windows-x64

update-submodule:
	git submodule update --init --remote --recursive

windows-x64:
	cd external/zedBSD && $(MAKE) -j4 -f apps/mikuscape-win32/Makefile LLVM_MINGW=$(LLVM_MINGW_PATH)
	cd external/zedBSD/build/mikuscape-win64 && zip -r ../../../../mikuscape-win64.zip Mikuscape

linux-x86_64:
	cd external/zedBSD && $(MAKE) -j4 -f apps/mikuscape-linux/Makefile
	cd external/zedBSD/build/mikuscape-linux && mkdir -p mikuscape && mv bin include lib share mikuscape/ && tar czf ../../../../mikuscape-linux-x86_64.tar.gz mikuscape

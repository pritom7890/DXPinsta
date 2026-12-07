CC = arm-none-eabi-gcc
LD = arm-none-eabi-gcc
OBJCOPY = arm-none-eabi-objcopy

CFLAGS = -fpic -march=armv5te -fvisibility=hidden -Os -mlittle-endian \
         -I"sdk/include" -I"src/include" -I"src/ResID" -I"src" \
         -D_MINIGUI_LIB_ -D_USE_MINIGUIENTRY -D_NOUNIX_ -D_FOR_WNC \
         -D__MRE_SDK__ -D__MRE_VENUS_NORMAL__ -D__MMI_MAIN_LCD_240X320__ \
         -D MRE -D GCC -D __MRE_COMPILER_GCC__ \
         -fdata-sections -ffunction-sections

SDK_OBJS := $(wildcard sdk/*.o sdk/lib/*.o)
SDK_LIBS := $(wildcard sdk/lib/*.a)

LDFLAGS = -Wl,--start-group $(SDK_OBJS) $(SDK_LIBS) -Wl,--end-group \
          -lstdc++ -fno-threadsafe-statics \
          -Wl,--gc-sections -fpic -fpcc-struct-return \
          --disable-libstdcxx-verbose -pie -lm -T "sdk/scat.ld"

SRCS = src/main.c src/mre_stub.c
OBJS = $(patsubst src/%.c,build/%.o,$(SRCS))

all: DXPinsta.vxp

build/%.o: src/%.c
	@mkdir -p build
	$(CC) $(CFLAGS) -c $< -o $@

build/DXPinsta.axf: $(OBJS)
	$(LD) $(OBJS) $(LDFLAGS) -o $@

build/DXPinsta.vxp: build/DXPinsta.axf
	$(OBJCOPY) -I elf32-little --add-section .vm_res=sdk/resource.bin $< $@

DXPinsta.vxp: build/DXPinsta.vxp
	python3 sdk/build.py build/DXPinsta.vxp DXPinsta.vxp

clean:
	rm -rf build DXPinsta.vxp

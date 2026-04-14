APP := window
ASM_SOURCES := $(wildcard asm/*.s asm/*.inc asm/generated/*.s)
LDFLAGS := -arch arm64 -mmacosx-version-min=11.0 -framework Cocoa -framework WebKit

.PHONY: all clean

all: $(APP)

$(APP): window.s $(ASM_SOURCES)
	clang $(LDFLAGS) -o $(APP) window.s

clean:
	rm -f $(APP)

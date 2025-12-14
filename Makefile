romname := nes_template

srcdir := src
builddir := build
rom := $(builddir)/$(romname).nes

AS := ca65
ASFLAGS := -g -t nes
LD := ld65
LDFLAGS := -t nes --dbgfile $(builddir)/$(romname).dbg

SRCS_S := $(wildcard $(srcdir)/*.s)
OBJS := $(SRCS_S:$(srcdir)/%.s=$(builddir)/%.o)

.PHONY: all
all: $(rom)

$(rom): $(OBJS)
	$(LD) $(LDFLAGS) -o $@ $^

$(OBJS): | $(builddir)

$(builddir):
	mkdir $(builddir)

$(builddir)/%.o: $(srcdir)/%.s
	$(AS) $(ASFLAGS) -o $@ $<

.PHONY: clean
clean:
	$(RM) -r $(builddir)

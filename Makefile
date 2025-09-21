#
#  Requires GNU make.
#

PROGRAM=carob

# CC=gcc
# CC=clang-6.0
# CC=tcc -DSDL_DISABLE_IMMINTRIN_H

MISC=-std=c99
WARNINGS=-Wall -Wextra -Wno-implicit-fallthrough -Wno-sign-compare -Wno-shadow -Wno-unused-parameter
OPTIMISE=-O1

# default flags for compiler, preprocessor and linker
CFLAGS ?= $(MISC) $(OPTIMISE) $(WARNINGS)
CPPFLAGS ?=
LDFLAGS ?= $(OPTIMISE)
LIBS ?=

OBJ_DIR=_build

DUMMY=$(OBJ_DIR)/zzdummy


#----- Object files ----------------------------------------------

OBJS = \
	$(OBJ_DIR)/nano_bsp.o

$(OBJ_DIR)/%.o: ./%.c
	$(CC) $(CFLAGS) $(CPPFLAGS) -o $@ -c $<


#----- Targets -----------------------------------------------

all: $(DUMMY) $(PROGRAM)

clean:
	rm -f $(PROGRAM) $(OBJ_DIR)/*.[oa]
	rm -f core core.* ERRS

$(PROGRAM): $(OBJS)
	$(CC) $^ -o $@ $(LDFLAGS) $(LIBS)

# this is used to create the OBJ_DIR directory
$(DUMMY):
	mkdir -p $(OBJ_DIR)
	@touch $@

.PHONY: all clean

#--- editor settings ------------
# vi:ts=8:sw=8:noexpandtab

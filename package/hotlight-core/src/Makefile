CC ?= gcc
CFLAGS ?= -Wall -Wextra -O2
LDFLAGS ?= -luci

SRCS = main.c config.c
OBJS = $(SRCS:.c=.o)
TARGET = hs-daemon

all: $(TARGET)

$(TARGET): $(OBJS)
	$(CC) $(CFLAGS) -o $@ $^ $(LDFLAGS)

%.o: %.c
	$(CC) $(CFLAGS) -c -o $@ $<

clean:
	rm -f $(OBJS) $(TARGET)

.PHONY: all clean

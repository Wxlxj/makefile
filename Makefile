<<<<<<< HEAD
SRC_DIR = ./src
BUILD_DIR = ./build
TARGET = $(BUILD_DIR)/world.out

CC = cc
CFLAGS = -Wall

# ./src/*.c
SRCS = $(shell find $(SRC_DIR) -name '*.c')
# ./src/*.c => ./build/*.o
OBJS = $(patsubst $(SRC_DIR)/%.c,$(BUILD_DIR)/%.o,$(SRCS))
# ./src/*.c => ./build/*.d
DEPS = $(patsubst $(SRC_DIR)/%.c,$(BUILD_DIR)/%.d,$(SRCS))

# 默认目标:
all: $(TARGET)

# build/xyz.d 的规则由 src/xyz.c 生成:
$(BUILD_DIR)/%.d: $(SRC_DIR)/%.c
	@mkdir -p $(dir $@); \
	rm -f $@; \
	$(CC) -MM $< >$@.tmp; \
	sed 's,\($*\)\.o[ :]*,$(BUILD_DIR)/\1.o $@ : ,g' < $@.tmp > $@; \
=======
#扫描src*.c
SRCS = $(wildcard *.c)

OBJTS = $(SRCS:.c=.o)
DEPS = $(SRCS:.c=.d)


TARGET = main.out


#默认目标
$(TARGET):$(OBJTS)
	cc -o $@ $^


#编写自动依赖规则
%.d: %.c
	rm -f $@;\
	$(CC) -MM $< > $@.tmp;\
    sed 's,\($*\)\.o[ :]*,\1.o $@:,g'  <$@.tmp >$@;\
>>>>>>> 修复版本0.1bug:no input,并改成单目录下的
	rm -f $@.tmp

# build/xyz.o 的规则由 src/xyz.c 生成:
$(BUILD_DIR)/%.o: $(SRC_DIR)/%.c
	@mkdir -p $(dir $@)
	$(CC) $(CFLAGS) -c -o $@ $<

# 链接:
$(TARGET): $(OBJS)
	@echo "buiding $@..."
	@mkdir -p $(dir $@)
	$(CC) -o $(TARGET) $(OBJS)

<<<<<<< HEAD
# 清理 build 目录:
=======

>>>>>>> 修复版本0.1bug:no input,并改成单目录下的
clean:
	@echo "clean..."
	rm -rf $(BUILD_DIR)

<<<<<<< HEAD
# 引入所有 .d 文件:
-include $(DEPS)
=======
#include .d 文件
-include $(DEPS)
>>>>>>> 修复版本0.1bug:no input,并改成单目录下的

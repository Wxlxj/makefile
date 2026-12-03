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
	rm -f $@.tmp



clean:
	rm -f *.o *.d $(TARGET)

#include .d 文件
-include $(DEPS)
SRC_DIR = ./src 
OBJTS_DIR = ./build

TARGET = $(OBJTS_DIR)/main.out

#扫描src*.c
SRCS = $(wildcar*.c)

OBJTS = $(SRCS: .c = .o)
DEPS = $(SRCS: .c = .d)



#默认目标
$(TARGRT):$(OBJTS)
	cc -o $@ $^


#编写自动依赖规则
%.d : %.c
	rm -f $@;\
	$(CC) -MM $< > $@.tmp;\
    sed 's,\($*)\.o[ :]#,\1.o $@ :,g'  <$@.tmp >$@;\
	rm -f $@.tmp


clean:
	rm -f *.o *.d $(TARGET)

#include .d 文件
include $(DEPS)
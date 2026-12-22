CC = cc
CFLAGS = -Wall -Wextra -Werror

COLLEN_SRC = Colleen.c
GRACE_SRC  = Grace.c
SULLY_SRC  = Sully.c

COLLEN_OBJ = $(COLLEN_SRC:.c=.o)
GRACE_OBJ  = $(GRACE_SRC:.c=.o)
SULLY_OBJ  = $(SULLY_SRC:.c=.o)

COLLEN_NAME = Collen
GRACE_NAME  = Grace
SULLY_NAME  = Sully

TARGETS = $(COLLEN_NAME) $(GRACE_NAME) $(SULLY_NAME)
OBJS    = $(COLLEN_OBJ) $(GRACE_OBJ) $(SULLY_OBJ)

all: $(TARGETS)

$(COLLEN_NAME): $(COLLEN_OBJ)
	$(CC) $(CFLAGS) $(COLLEN_OBJ) -o $(COLLEN_NAME)

$(GRACE_NAME): $(GRACE_OBJ)
	$(CC) $(CFLAGS) $(GRACE_OBJ) -o $(GRACE_NAME)

$(SULLY_NAME): $(SULLY_OBJ)
	$(CC) $(CFLAGS) $(SULLY_OBJ) -o $(SULLY_NAME)

%.o: %.c Makefile
	$(CC) $(CFLAGS) -c $< -o $@

clean:
	rm -f $(OBJS)

fclean: clean
	rm -f $(TARGETS) Colleen Sully Sully_* Grace tmp_Colleen Grace_kid.c

re: fclean all

.PHONY: all clean fclean re

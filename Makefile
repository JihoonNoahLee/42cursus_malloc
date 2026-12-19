# **************************************************************************** #
#                                                                              #
#                                                         :::      ::::::::    #
#    Makefile                                           :+:      :+:    :+:    #
#                                                     +:+ +:+         +:+      #
#    By: jihoolee <jihoolee@student.42SEOUL.kr>     +#+  +:+       +#+         #
#                                                 +#+#+#+#+#+   +#+            #
#    Created: 2024/11/15 00:49:18 by jihoolee          #+#    #+#              #
#    Updated: 2026/12/17 01:23:08 by jihoolee         ###   ########.fr        #
#                                                                              #
# **************************************************************************** #

ifeq ($(HOSTTYPE),)
	HOSTTYPE := $(shell uname -m)_$(shell uname -s)
endif

AR			=	ar
ARFLAGS		=	rcs

CC			=	gcc
CFLAGS		=	-Wall -Wextra -Werror -fPIC

RM			=	rm -rf

NAME		=	libft_malloc_$(HOSTTYPE).so
LIB_NAME	=	libft_malloc.so

INCLUDE_DIR	=	include

SRC_DIR		=	src
SRC			=	malloc.c \
				__find_next_available.c \
				_allocate.c \
				_free_block.c \
				_get_allocated_bytes.c \
				_get_mem_type.c \
				_get_pool_by_block.c \
				_pool_traversal.c \
				_release_pool.c \
				_show_alloc_mem_pool.c

OBJ_DIR		=	obj
OBJS		=	$(addprefix $(OBJ_DIR)/, $(SRC:.c=.o))

LIBFT_DIR	=	libft
LIBFT		=	libft.a

TEST_SRC	=	test/test_main.c
TEST_OBJ	=	$(TEST_SRC:.c=.o)


.PHONY: all clean fclean re test

all: $(LIB_NAME)

$(LIB_NAME): $(NAME)
	ln -sf $(NAME) $(LIB_NAME)

clean:
	$(RM) $(OBJ_DIR) $(TEST_OBJ) test/print_mem.o test.out
	make -C $(LIBFT_DIR) clean

fclean: clean
	$(RM) $(NAME)
	$(RM) $(LIB_NAME)
	make -C $(LIBFT_DIR) fclean

re: fclean all

test: $(LIB_NAME) $(TEST_OBJ)
	$(CC) $(CFLAGS) -o test.out $(TEST_OBJ) -L. -lft_malloc -Wl,-rpath,. -I $(INCLUDE_DIR) -I $(LIBFT_DIR) -I test

$(NAME): $(OBJS) $(LIBFT_DIR)/$(LIBFT)
	$(CC) -shared -o $@ $(OBJS) -L$(LIBFT_DIR) -lft -L$(LIBFT_DIR) -I $(INCLUDE_DIR) -I $(LIBFT_DIR)

$(OBJ_DIR)/%.o: $(SRC_DIR)/%.c
	@mkdir -p $(OBJ_DIR)
	$(CC) $(CFLAGS) -I $(INCLUDE_DIR) -I $(LIBFT_DIR) -I test -c $< -o $@

test/%.o: test/%.c
	$(CC) $(CFLAGS) -I $(INCLUDE_DIR) -I $(LIBFT_DIR) -c $< -o $@

$(LIBFT_DIR)/$(LIBFT):
	make -C $(LIBFT_DIR)



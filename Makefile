# **************************************************************************** #
#                             MINISHELL - MAKEFILE                             #
# **************************************************************************** #

# Project name
NAME        := minishell

# Compiler and flags
CC          := cc
CFLAGS      := -Wall -Wextra -Werror

# Libft
LIBFT_DIR   := libft
LIBFT_A     := $(LIBFT_DIR)/libft.a
LIBFT_INC   := -I$(LIBFT_DIR)

# Source files
SRCS        := main.c parser.c executor.c builtin.c signals.c utils.c
OBJS        := $(SRCS:.c=.o)

# Includes
INCLUDES    := -I.

# Default rule
all: $(NAME)

# Linking the final executable
$(NAME): $(LIBFT_A) $(OBJS)
	$(CC) $(CFLAGS) $(OBJS) $(LIBFT_A) -o $(NAME)

# Build Libft
$(LIBFT_A):
	@$(MAKE) -C $(LIBFT_DIR)

# Compilation rule
%.o: %.c
	$(CC) $(CFLAGS) $(INCLUDES) $(LIBFT_INC) -c $< -o $@

# Clean object files
clean:
	rm -f $(OBJS)
	@$(MAKE) -C $(LIBFT_DIR) clean

# Full clean (object files + executable)
fclean: clean
	rm -f $(NAME)
	@$(MAKE) -C $(LIBFT_DIR) fclean

# Rebuild everything
re: fclean all

.PHONY: all clean fclean re

# **************************************************************************** #
#                                                                              #
#                                                         :::      ::::::::    #
#    Makefile                                           :+:      :+:    :+:    #
#                                                     +:+ +:+         +:+      #
#    By: mramos-2 <mramos-2@student.42malaga.com    +#+  +:+       +#+         #
#                                                 +#+#+#+#+#+   +#+            #
#    Created: 2025/07/23 10:29:13 by mramos-2          #+#    #+#              #
#    Updated: 2025/09/09 12:21:50 by mramos-2         ###   ########.fr        #
#                                                                              #
# **************************************************************************** #

NAME = minitalk
CLIENT_NAME = client
SERVER_NAME = server

INCLUDES = -I includes

CC = cc
CFLAGS = -Wall -Wextra -Werror
RM = rm -f

FT_PRINTF = libftprintf.a
FT_PRINTF_PATH = lib/ft_printf/

SRCS_CLIENT = src/client.c src/ft_atoi.c
SRCS_SERVER = src/server.c
OBJS_CLIENT = $(SRCS_CLIENT:.c=.o)
OBJS_SERVER = $(SRCS_SERVER:.c=.o)

all: $(NAME)

$(NAME): $(FT_PRINTF_PATH)$(FT_PRINTF) $(OBJS_CLIENT) $(OBJS_SERVER)
	$(CC) $(CFLAGS) -o $(CLIENT_NAME) $(OBJS_CLIENT) $(FT_PRINTF_PATH)$(FT_PRINTF) $(INCLUDES)
	$(CC) $(CFLAGS) -o $(SERVER_NAME) $(OBJS_SERVER) $(FT_PRINTF_PATH)$(FT_PRINTF) $(INCLUDES)

$(FT_PRINTF_PATH)$(FT_PRINTF):
	make -C $(FT_PRINTF_PATH)

$(OBJS_CLIENT): %.o: %.c
	$(CC) $(CFLAGS) $(INCLUDES) -c $< -o $@

$(OBJS_SERVER): %.o: %.c
	$(CC) $(CFLAGS) $(INCLUDES) -c $< -o $@

clean:
	make -C $(FT_PRINTF_PATH) clean
	$(RM) $(OBJS_CLIENT) $(OBJS_SERVER)

fclean: clean
	make -C $(FT_PRINTF_PATH) fclean
	$(RM) $(CLIENT_NAME) $(SERVER_NAME)

re: fclean all

.PHONY: all clean fclean re


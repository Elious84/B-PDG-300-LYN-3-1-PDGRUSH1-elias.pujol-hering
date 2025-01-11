##
## EPITECH PROJECT, 2023
## Makefile
## File description:
## Makefile
##

HFILES = PushwapChecker.hs
NAME = pushswap_checker

$(NAME):
	ghc -o $(NAME) $(HFILES) -g3

all: $(NAME)

clean:
	rm -rf $(wildcard *.o) $(wildcard *.hi)

fclean:
	rm -rf $(wildcard *.o) $(wildcard *.hi) rm -f $(NAME)

re: fclean $(NAME) clean

.PHONY : all clean fclean re

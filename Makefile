##
## EPITECH PROJECT, 2023
## Makefile
## File description:
## Makefile
##

HFILES = app/Main.hs
NAME = pushswap_checker

$(NAME):
	ghc -isrc -o $(NAME) $(HFILES) -g3

all: $(NAME)

clean:
	rm -rf app/*.o app/*.hi src/*.o src/*.hi

fclean:
	rm -rf app/*.o app/*.hi src/*.o src/*.hi
	rm -f $(NAME)

test_run:
	cd test/pushswap && stack test --coverage && \
    stack hpc report --all --destdir ../coverage

re: fclean $(NAME) clean

.PHONY : all clean fclean re

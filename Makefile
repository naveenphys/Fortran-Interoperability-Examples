FC=gfortran -g -Wall
CC=gcc -g -Wall

main.exe: main.o c_utils.o mod_f_utils.o
	$(FC) -o main.exe main.o c_utils.o mod_f_utils.o

mod_f_utils.o: mod_f_utils.f90
	$(FC) -c mod_f_utils.f90 -o mod_f_utils.o

c_utils.o: c_utils.c
	$(CC) -c c_utils.c -o c_utils.o

main.o: main.f90
	$(FC) -c main.f90 -o main.o

clean:
	rm -rf *.o *.mod *.exe

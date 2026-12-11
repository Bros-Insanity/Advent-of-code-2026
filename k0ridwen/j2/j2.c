#include "stdio.h"
#include "fcntl.h"
#include "stdlib.h"
#include "unistd.h"

char get_pos(char c) {
	switch(c) {
		case 'r':
			return 0;
		case 'o':
			return 1;
		case 'y':
			return 2;
		case 'g':
			return 3;
		case 'b':
			return 4;
		case 'd':
			return 5;
	}
	return -1;
}

int main() {
	const int fd = open("input.txt", O_RDONLY, S_IRUSR);

	lseek(fd, 0, SEEK_SET);
	ssize_t file_size = lseek(fd, 0, SEEK_END);
	lseek(fd, 0, SEEK_SET);
	char content[file_size + 1];
	read(fd, content, file_size);
	content[file_size] = '\0';

	char d;
	int total = (((get_pos(content[0] - get_pos('r'))) % 6) + 6) % 6;
	short i = 1;
	while(content[i] != '\0') {
		d = get_pos(content[i]) - get_pos(content[i-1]);
		int step = (d != 0) ? ((d % 6) + 6) % 6 : 6;
		total = total + step;
		i++;
	}

	// p1
	printf("%d\n", total);

	//p2
	printf("%d\n", file_size * 6 - 5);
	return 0;
}
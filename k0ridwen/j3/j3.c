#include "stdio.h"
#include "fcntl.h"
#include "stdlib.h"
#include "unistd.h"
#include "string.h"

int check_if_square(char** map, int i, int j, int nb_elt_by_line, int nb_lines) {
	int count = 0;
	for (int k = j+1; k < nb_elt_by_line; k++) {
		if (map[i][k] == '#') {
			int side = k - j;
			if (i + side < nb_lines) {
				if (map[i+side][j] == '#' && map[i+side][k] == '#') { count++; }
			}
		}
	}
	return count;
}

int main() {
	const int fd = open("input.txt", O_RDONLY, S_IRUSR);
	ssize_t file_size = lseek(fd, 0, SEEK_END);
	lseek(fd, 0, SEEK_SET);
	char* content = calloc(file_size + 1, sizeof(char));
	read(fd, content, file_size);
	content[file_size] = '\0';
	int nb_elt_by_line = (int)(strchr(content, '\n') - content);
	int nb_lines = (file_size + 1) / (nb_elt_by_line + 1);

	char** map = (char**)calloc(nb_lines, sizeof(char*));
	for (int i = 0; i < nb_lines; i++) {
		map[i] = (char*)calloc(nb_elt_by_line, sizeof(char));
	}

	for(int i = 0; i < nb_lines; i++) {
		memcpy(map[i], content, nb_elt_by_line*sizeof(char));
		content = content + nb_elt_by_line + 1;
	}

	int counter = 0;
	int res;
	for (int i = 0; i < nb_lines; i++) {
		for (int j = 0; j < nb_elt_by_line; j++) {
			if(map[i][j] == '#') {
				res = check_if_square(map, i, j, nb_elt_by_line, nb_lines);
				counter = counter + res;
			}
		}
	}
	
	//p1
	printf("%d\n", counter);
	
	return 0;
}
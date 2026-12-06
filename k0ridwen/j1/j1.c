#include "stdio.h"
#include "fcntl.h"
#include "stdlib.h"
#include "unistd.h"

char contains(short number, short* numbers, short len) {
	for (short i = 0; i < len; i++) {
		if (number == numbers[i]) {
			return 1;
		}
	}
	return 0;
}


int main() {
	const int fd = open("input.txt", O_RDONLY, S_IRUSR);

	short* numbers = calloc(2008, sizeof(short));
	char* buffer = calloc(4, sizeof(char));

	lseek(fd, 0, SEEK_SET);
	for(short i = 0; i < 2008; i++) {
		read(fd, buffer, 4);
		buffer[3] = '\0';

		numbers[i] = (short)atoi(buffer);
	}
	free(buffer);

	short counter = 0;
	short* single_numbers = calloc(1, sizeof(short));
	for (short i = 0; i < 2008; i++) {
		if (!contains(numbers[i], single_numbers, counter)) {
			single_numbers[counter] = numbers[i];
			counter++;
			single_numbers = realloc(single_numbers, counter * sizeof(short));
		}
	}

	short* counters = calloc(counter, sizeof(short));
	for (short i = 0; i < counter; i++) {
		for (short j = 0; j < 2008; j++) {
			if (single_numbers[i] == numbers[j]) {
				counters[i]++;
			}
		}
	}

	short best[3] = {0, 0, 0};
	short bi[3] = {0, 0, 0};
	for (short i = 0; i < counter; i++) {
		for (short k = 0; k < 3; k++) {
			if (counters[i] > best[k]) {
				for (short j = 2; j > k; j--) {
					best[j] = best[j - 1];
					bi[j] = bi[j - 1];
				}
				best[k] = counters[i];
				bi[k] = i;
				break;
			}
		}
	}

	// partie 1
	printf("%d: %d ; %d: %d ; %d: %d\n", single_numbers[bi[0]], best[0], single_numbers[bi[1]], best[1], single_numbers[bi[2]], best[2]);
	printf("%d\n", single_numbers[bi[0]] * single_numbers[bi[1]] * single_numbers[bi[2]]);

	short worst[3] = {2008, 2008, 2008};
	short wi[3] = {0, 0, 0};
	for (short i = 0; i < counter; i++) {
		for (short k = 0; k < 3; k++) {
			if (counters[i] < worst[k]) {
				for (short j = 2; j > k; j--) {
					worst[j] = worst[j - 1];
					wi[j] = wi[j - 1];
				}
				worst[k] = counters[i];
				wi[k] = i;
				break;
			}
		}
	}

	// partie 2
	printf("%d: %d ; %d: %d ; %d: %d\n", single_numbers[wi[0]], worst[0], single_numbers[wi[1]], worst[1], single_numbers[wi[2]], worst[2]);
	printf("%d\n", single_numbers[wi[0]] * single_numbers[wi[1]] * single_numbers[wi[2]]);

	free(numbers);
	free(single_numbers);
	free(counters);
	close(fd);
	return 0;
}

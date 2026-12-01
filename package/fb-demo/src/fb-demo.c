#include <stdio.h>
#include <stdint.h>
#include <fcntl.h>
#include <unistd.h>
#include <sys/mman.h>

#define WIDTH   240
#define HEIGHT  320
#define FB_SIZE (WIDTH * HEIGHT * 4)

int main(void) {

    int fd;
    char *filename = "/dev/fb0";
    uint32_t *fb;

    fd = open(filename, O_RDWR);
    
    if (fd == -1) {
        perror("open");
        return 1;
    }
    fb = (uint32_t *)mmap(NULL, FB_SIZE, PROT_READ|PROT_WRITE, MAP_SHARED, fd, 0);

    if (fb == MAP_FAILED) {
        perror("mmap");
        return 1;
    }
    
    
    for(int y=0; y<HEIGHT;y++){
    for(int x=0; x<WIDTH;x++){
      if (y<106) {fb[y * 240 + x] = 0x00FF0000;}
      else if (y<213) {fb[y * 240 + x] = 0x0000FF00;}
      else {fb[y * 240 + x] = 0x000000FF;}
    }
    }
    munmap(fb, FB_SIZE);
    close(fd);
    printf("Done!\n");
    return 0;
}

#define _GNU_SOURCE
#include "gl_profile.h"
#include <sys/system_properties.h>
#include <fcntl.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <sys/wait.h>
#include <unistd.h>

/* Run /system/bin/getprop directly instead of musl popen(), which hardcodes
 * /bin/sh -> /vendor/bin/mksh and is denied to untrusted_app by SELinux. */
int __system_property_get(const char *name, char *value) {
    if (!name || !value)
        return 0;
    int pfd[2];
    if (pipe(pfd) != 0)
        return 0;
    pid_t pid = fork();
    if (pid < 0) {
        close(pfd[0]);
        close(pfd[1]);
        return 0;
    }
    if (pid == 0) {
        dup2(pfd[1], STDOUT_FILENO);
        close(pfd[0]);
        close(pfd[1]);
        int dn = open("/dev/null", O_RDWR | O_CLOEXEC);
        if (dn >= 0) {
            dup2(dn, STDERR_FILENO);
            if (dn > 2)
                close(dn);
        }
        execl("/system/bin/getprop", "getprop", name, (char *)NULL);
        _exit(127);
    }
    close(pfd[1]);
    value[0] = 0;
    size_t used = 0;
    char buf[128];
    ssize_t n;
    while (used < PROP_VALUE_MAX - 1 &&
           (n = read(pfd[0], buf, sizeof(buf))) > 0) {
        if (used + (size_t)n > PROP_VALUE_MAX - 1)
            n = (ssize_t)(PROP_VALUE_MAX - 1 - used);
        memcpy(value + used, buf, (size_t)n);
        used += (size_t)n;
    }
    value[used] = 0;
    close(pfd[0]);
    int st;
    while (waitpid(pid, &st, 0) < 0)
        ;
    while (used && (value[used - 1] == '\n' || value[used - 1] == '\r'))
        value[--used] = 0;
    return (int)used;
}

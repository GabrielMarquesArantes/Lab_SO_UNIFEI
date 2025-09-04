#include <unistd.h>
#include <sys/wait.h>

int main()
{
pid_t child_pid;
char *cmd[] = {"ls", "-l", NULL};

child_pid = fork();

if(child_pid == 0)
{
execvp("ls", cmd);
}
else
{
wait(NULL);
}

return 0;
}
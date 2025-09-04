#include <unistd.h>
#include <sys/wait.h>

int main()
{
pid_t child_pid;

child_pid = fork();

if(child_pid == 0)
{
execl("/bin/ls", "ls", NULL);
}
else
{
wait(NULL);
}

return 0;
}
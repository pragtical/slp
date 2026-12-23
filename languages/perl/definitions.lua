return {
  ["operators"] = { "->", "::" },
  ["namespace_operators"] = { "::" },
  ["sigils"] = { "$", "@", "%" },
  ["version"] = 1,
  ["language"] = "Perl",
  ["files"] = { "%.pm$", "%.pl$" },
  ["headers"] = { "^#!.*[ /]perl" },
  ["words"] = {
    ["keyword"] = "-A -B -C -M -O -R -S -T -W -X -b -c -d -e -f -g -k -l -o -p -r -s -t -u -w -x -z AUTOLOAD BEGIN CHECK DESTROY END INIT SUPER UNITCHECK __PACKAGE__ abs accept alarm atan2 bind binmode bless caller chdir chmod chomp chop chown chr chroot close closedir connect cos crypt dbmclose dbmopen defined delete die do dump each else elsif endgrent endhostent endnetent endprotoent endpwent endservent eof$ eval exec exists exit fcntl fileno flock for fork format formline getc getgrent getgrgid getgrnam gethostbyaddr gethostbyname gethostent getlogin getnetbyaddr getnetbyname getnetent getpeername getpgrp getppid getpriority getprotobyname getprotobynumber getprotoent getpwent getpwnam getpwuid getservbyname getservbyport getservent getsockname getsockopt glob gmtime goto grep hex if index int ioctl join keys kill last lc lcfirst length link listen local localtime log lstat map mkdir msgctl msgget msgrcv msgsnd my new next no not oct open opendir ord our pack package pipe pop pos print printf prototype push quotemeta rand read readdir readline readlink readpipe recv redo ref rename require reset return reverse rewinddir rindex rmdir say scalar seek seekdir select semctl semget semop send setgrent sethostent setnetent setpgrp setpriority setprotoent setpwent setservent setsockopt shift shmctl shmget shmread shmwrite shutdown sin sleep socket socketpair sort splice split sprintf sqrt srand stat state study sub substr symlink syscall sysopen sysread sysseek system syswrite tell telldir tie tied time times truncate uc ucfirst umask undef unless unlink unpack unshift untie use utime values vec wait waitpid wantarray warn while write",
    ["operator"] = "cmp eq ge gt le lt ne",
    ["type"] = "STDERR STDOUT strict warnings",
  },
}

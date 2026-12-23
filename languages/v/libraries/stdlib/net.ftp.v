// Use `import net.ftp` for ftp support. The module provides `new`.
module ftp

  // cd changes the current working directory to the specified remote directory `dir`.
  pub fn (s FTP) cd(dir string) !

  // close closes the FTP connection.
  pub fn (s FTP) close() !

  // connect establishes an FTP connection to the host at `oaddress` (ip:port).
  pub fn (s FTP) connect(oaddress string) !bool

  // dir returns a list of the files in the current working directory.
  pub fn (s FTP) dir() ![]string

  // get retrieves `file` from the remote host.
  // Malformed passive-mode host or port fields return an error before a data connection is opened.
  pub fn (s FTP) get(file string) ![]u8

  // login sends the "USER `user`" and "PASS `passwd`" commands to the remote host.
  pub fn (s FTP) login(user string, passwd string) !bool

  // pwd returns the current working directory on the remote host for the logged in user.
  pub fn (s FTP) pwd() !string

  // new returns an `FTP` instance.
  pub fn new() FTP

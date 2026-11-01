#
# Class to set the postfixadmin client program to use
#
# Parameters:
# @param path
#   array of search path
# @param cmd
#   the postfixadmin-cli program
#   defaults to:
#   'bash /usr/share/postfixadmin/scripts/postfixadmin-cli'
#
class postfixadmin::cli::params (
  Array[Stdlib::Absolutepath] $path = ['/bin','/usr/bin'],
  String[1]                   $cmd  = 'bash /usr/share/postfixadmin/scripts/postfixadmin-cli',
) {
}

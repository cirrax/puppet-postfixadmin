#
# This fixes debian bug #856338
#
# see:
# https://bugs.debian.org/cgi-bin/bugreport.cgi?bug=856338
#
# @param docroot
#  the document root
#
class postfixadmin::fix_debian_bug (
  Stdlib::Absolutepath $docroot = '/usr/share/postfixadmin',
) {
  file { "${docroot}/templates_c":
    ensure => 'directory',
    owner  => 'root',
    group  => 'www-data',
    mode   => '0770',
  }
}

#
# install database
#
# @param dbpass
#  password to connect to the database.
# @param dbtype
#  database type to use currently mysql or mysqli
#  is supported.
# @param dbname
#  name of the database
#  defaults to: 'postfixadmin'
# @param dbuser
#  username to connect to the database.
#  defaults to: 'postfixadmin'
# @param basepath
#  basepath for database, defaults to undef
# @param dbport
#  port to connect to db defaults to '3306' (mysql)
# @param host
#  host that is allowed to connect for database creation
#  defaults to 'localhost'
# @param host_config
#  host that is used to connect to database
#  defaults to same as host.
# @param dbconfig_inc
#  where to write the db config.
#  defaults to '/etc/postfixadmin/dbconfig.inc.php' set in hiera.
#  if you do not want to write, set it to undef (~)
# @param create_db
#  set this to false if you do not like to create
#  the database.
#
class postfixadmin::db (
  String[8]                      $dbpass       = 'CHANGEME',
  String[1]                      $dbtype       = 'mysql',
  String[1]                      $dbname       = 'postfixadmin',
  String[1]                      $dbuser       = 'postfixadmin',
  String[1]                      $host         = 'localhost',
  Optional[String[1]]            $host_config  = undef,
  Optional[String[1]]            $basepath     = undef,
  String[1]                      $dbport       = '3306',
  Optional[Stdlib::Absolutepath] $dbconfig_inc = undef,
  Boolean                        $create_db    = true,
) {
  if $create_db {
    case $dbtype {
      'mysql': { include postfixadmin::db::mysql }
      'mysqli': { include postfixadmin::db::mysql }
      default: { fail("Database '${dbtype}' is not supported") }
    }
  }

  if $dbconfig_inc {
    file { $dbconfig_inc:
      owner   => 'root',
      group   => 'www-data',
      mode    => '0640',
      content => epp('postfixadmin/dbconfig.inc.epp', {
        'dbpass'   => $dbpass,
        'dbtype'   => $dbtype,
        'dbname'   => $dbname,
        'dbuser'   => $dbuser,
        'host'     => pick($host_config, $host),
        'basepath' => $basepath,
        'dbport'   => $dbport,
      }),
    }
  }
}

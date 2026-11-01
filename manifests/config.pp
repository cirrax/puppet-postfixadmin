#
# class for postfixadmin configuration 
#
# @param config_file
#  configuration file to use
# @param configs
#  Hash of configuration variables to set.
#  Defaults to {}
#  Remark: hiera hash merged
# @param owner
#  configfile owner
# @param group
#  configfile group
# @param mode
#  configfile mode
#
class postfixadmin::config (
  Stdlib::Absolutepath  $config_file = '/etc/postfixadmin/config.local.php',
  Postfixadmin::Configs $configs                   = {},
  String[1]             $owner                     = 'root',
  String[1]             $group                     = 'www-data',
  String[1]             $mode                      = '0640',
) {
  file { $config_file:
    owner   => $owner,
    group   => $group,
    mode    => $mode,
    content => epp('postfixadmin/config.epp', { configs => $configs }),
  }
}

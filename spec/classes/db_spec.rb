# frozen_string_literal: true

require 'spec_helper'

describe 'postfixadmin::db' do
  let(:pre_condition) { ['include mysql::params'] }
  let(:hiera_config) { 'spec/hiera.yaml' }

  let :default_params do
    { dbtype: 'mysql',
      dbname: 'postfixadmin',
      dbuser: 'postfixadmin',
      dbpass: 'CHANGEME',
      host: 'localhost', }
  end

  shared_examples 'postfixadmin::db shared examples' do
    it { is_expected.to compile.with_all_deps }

    it {
      is_expected.to contain_class('postfixadmin::db::mysql')
    }
  end

  on_supported_os.each do |os, os_facts|
    context "on #{os}" do
      let(:facts) { os_facts }

      context 'with defaults' do
        let :params do
          default_params
        end

        it_behaves_like 'postfixadmin::db shared examples'
        # we overwrite this dbconfig_inc to ~ in rspec hiera !
        it { is_expected.not_to contain_file('/etc/postfixadmin/dbconfig.inc.php') }
      end

      context 'without dbconfig file' do
        let :params do
          default_params.merge(
            dbconfig_inc: '/etc/postfixadmin/dbconfig.inc.php',
          )
        end

        it_behaves_like 'postfixadmin::db shared examples'
        it {
          is_expected.to contain_file('/etc/postfixadmin/dbconfig.inc.php')
            .with_owner('root')
            .with_group('www-data')
            .with_mode('0640')
        }
      end
    end
  end
end

# frozen_string_literal: true

require 'test_plugin_helper'

class ForemanExpireHostsHostgroupExtTest < ActiveSupport::TestCase
  test 'accepts a positive number of days' do
    hostgroup = FactoryBot.build(:hostgroup, expire_hosts_default_expiry_days: 14)

    assert_valid hostgroup
  end

  test 'rejects a non-positive number of days' do
    hostgroup = FactoryBot.build(:hostgroup, expire_hosts_default_expiry_days: 0)

    refute_valid hostgroup
    assert_includes hostgroup.errors, :expire_hosts_default_expiry_days
  end

  test 'inherits the nearest expiry period' do
    parent = FactoryBot.create(:hostgroup, expire_hosts_default_expiry_days: 14)
    child = FactoryBot.create(:hostgroup, parent: parent)
    grandchild = FactoryBot.build(:hostgroup, parent: child, expire_hosts_default_expiry_days: 3)

    assert_equal 14, child.inherited_expire_hosts_default_expiry_days
    assert_equal 3, grandchild.inherited_expire_hosts_default_expiry_days
  end

  test 'does not require an expiry period' do
    hostgroup = FactoryBot.build(:hostgroup)

    assert_valid hostgroup
    assert_nil hostgroup.inherited_expire_hosts_default_expiry_days
  end
end

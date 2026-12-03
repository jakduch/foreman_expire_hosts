# frozen_string_literal: true

require 'test_plugin_helper'

module Api
  module V2
    class HostgroupsControllerTest < ActionController::TestCase
      test 'creates a host group with a default expiry period' do
        post :create, params: {
          hostgroup: {
            name: 'Ephemeral hosts',
            expire_hosts_default_expiry_days: 14,
          },
        }

        assert_response :created
        response = JSON.parse(@response.body)
        assert_equal 14, response['expire_hosts_default_expiry_days']
        assert_equal 14, response['inherited_expire_hosts_default_expiry_days']
      end

      test 'shows the inherited default expiry period' do
        parent = FactoryBot.create(:hostgroup, expire_hosts_default_expiry_days: 14)
        child = FactoryBot.create(:hostgroup, parent: parent)

        get :show, params: { id: child.to_param }

        assert_response :success
        response = JSON.parse(@response.body)
        assert_nil response['expire_hosts_default_expiry_days']
        assert_equal 14, response['inherited_expire_hosts_default_expiry_days']
      end
    end
  end
end

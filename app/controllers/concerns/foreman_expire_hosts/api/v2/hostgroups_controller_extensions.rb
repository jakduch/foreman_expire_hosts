# frozen_string_literal: true

module ForemanExpireHosts
  module Api
    module V2
      module HostgroupsControllerExtensions
        extend Apipie::DSL::Concern

        update_api(:create, :update) do
          param :hostgroup, Hash do
            param :expire_hosts_default_expiry_days, Integer,
              desc: 'Default number of days before hosts in this host group expire'
          end
        end
      end
    end
  end
end

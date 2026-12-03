# frozen_string_literal: true

module ForemanExpireHosts
  module HostgroupExt
    extend ActiveSupport::Concern

    included do
      validates :expire_hosts_default_expiry_days,
        numericality: { only_integer: true, greater_than: 0 },
        allow_nil: true
    end

    def inherited_expire_hosts_default_expiry_days
      expire_hosts_default_expiry_days || parent&.inherited_expire_hosts_default_expiry_days
    end
  end
end

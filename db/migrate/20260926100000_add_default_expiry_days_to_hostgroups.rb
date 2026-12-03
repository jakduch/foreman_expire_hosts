# frozen_string_literal: true

class AddDefaultExpiryDaysToHostgroups < ActiveRecord::Migration[6.0]
  def change
    add_column :hostgroups, :expire_hosts_default_expiry_days, :integer
  end
end

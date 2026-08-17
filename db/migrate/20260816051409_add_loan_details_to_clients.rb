class AddLoanDetailsToClients < ActiveRecord::Migration[8.1]
  def change
    add_column :clients, :loan_id, :string
    add_column :clients, :curp, :string
    add_column :clients, :loan_status, :string
    add_column :clients, :payment_date, :date
    add_column :clients, :last_payment_amount, :decimal
  end
end

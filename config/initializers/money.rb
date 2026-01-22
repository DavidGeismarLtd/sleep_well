MoneyRails.configure do |config|
  # Set default currency
  config.default_currency = :gbp

  # Set default bank object
  config.default_bank = Money::Bank::VariableExchange.new(Money::RatesStore::Memory.new)

  # Add exchange rates if needed
  # config.default_bank.add_rate(:usd, :gbp, 0.79)

  # Register a custom currency
  # config.register_currency = {
  #   priority: 1,
  #   iso_code: "GBP",
  #   name: "British Pound",
  #   symbol: "£",
  #   subunit: "Penny",
  #   subunit_to_unit: 100,
  #   separator: ".",
  #   delimiter: ","
  # }
end


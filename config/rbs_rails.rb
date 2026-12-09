RbsRails.configure do |config|
  # The schema is owned and migrated by jobscan (Flyway, db/jobscan_migrations); this app has no Rails migrations to check.
  config.check_db_migrations = false
end

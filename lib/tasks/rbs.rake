begin
  require "rbs_rails/rake_task"

  RbsRails::RakeTask.new
rescue LoadError
  # rbs_rails is only in the development and test groups, so production has no rbs tasks.
end

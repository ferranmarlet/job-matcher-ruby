D = Steep::Diagnostic

target :app do
  signature "sig"

  check "app"
  check "lib"

  # Lenient until the hand-written signatures for app/ catch up with the generated ones.
  configure_code_diagnostics(D::Ruby.lenient)
end
